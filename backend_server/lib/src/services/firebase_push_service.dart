import 'dart:convert';
import 'dart:io';

import 'package:googleapis_auth/auth_io.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class FirebasePushService {
  FirebasePushService._();

  static const _scope = 'https://www.googleapis.com/auth/firebase.messaging';

  static String _credentialPath() {
    final configured = Platform.environment['GOOGLE_APPLICATION_CREDENTIALS'];

    if (configured != null && configured.trim().isNotEmpty) {
      return configured.trim();
    }

    final home = Platform.environment['HOME'];

    if (home == null || home.isEmpty) {
      throw StateError(
        'GOOGLE_APPLICATION_CREDENTIALS is not configured.',
      );
    }

    return '$home/.config/tourvia/firebase-service-account.json';
  }

  static Future<bool> sendToUser(
    Session session, {
    required String userId,
    required String title,
    required String body,
    Map<String, String> data = const {},
  }) async {
    try {
      final profile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId),
      );

      final token = profile?.fcmToken?.trim();

      if (token == null || token.isEmpty) {
        session.log(
          'TOURVIA FCM SKIPPED: no token for user $userId',
        );
        return false;
      }

      return await _sendToToken(
        session,
        token: token,
        title: title,
        body: body,
        data: data,
      );
    } catch (error) {
      session.log('TOURVIA FCM ERROR: $error');
      return false;
    }
  }

  static Future<bool> _sendToToken(
    Session session, {
    required String token,
    required String title,
    required String body,
    required Map<String, String> data,
  }) async {
    AuthClient? client;

    try {
      final credentialFile = File(_credentialPath());

      if (!await credentialFile.exists()) {
        throw StateError(
          'Firebase service-account file not found.',
        );
      }

      final decoded = jsonDecode(await credentialFile.readAsString());

      if (decoded is! Map<String, dynamic>) {
        throw StateError(
          'Invalid Firebase service-account JSON.',
        );
      }

      final projectId = (decoded['project_id'] as String?)?.trim();

      if (projectId == null || projectId.isEmpty) {
        throw StateError(
          'Firebase project_id is missing.',
        );
      }

      final credentials = ServiceAccountCredentials.fromJson(decoded);

      client = await clientViaServiceAccount(
        credentials,
        const [_scope],
      );

      final response = await client.post(
        Uri.parse(
          'https://fcm.googleapis.com/v1/projects/'
          '$projectId/messages:send',
        ),
        headers: const {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'message': {
            'token': token,
            'notification': {
              'title': title,
              'body': body,
            },
            'data': data,
            'android': {
              'priority': 'high',
            },
          },
        }),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        session.log(
          'TOURVIA FCM SENT: $title',
        );
        return true;
      }

      session.log(
        'TOURVIA FCM FAILED '
        '${response.statusCode}: ${response.body}',
      );

      return false;
    } catch (error) {
      session.log('TOURVIA FCM SEND ERROR: $error');
      return false;
    } finally {
      client?.close();
    }
  }
}
