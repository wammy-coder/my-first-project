import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

class FcmService {
  FcmService._();

  static String? currentToken;

  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp();

      FirebaseMessaging.onBackgroundMessage(
        firebaseMessagingBackgroundHandler,
      );

      final messaging = FirebaseMessaging.instance;

      final settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      debugPrint(
        'TOURVIA FCM PERMISSION: ${settings.authorizationStatus}',
      );

      currentToken = await messaging.getToken();

      debugPrint('==============================================');
      debugPrint('TOURVIA_FCM_TOKEN=$currentToken');
      debugPrint('==============================================');

      messaging.onTokenRefresh.listen((newToken) {
        currentToken = newToken;
        debugPrint('TOURVIA_FCM_TOKEN_REFRESH=$newToken');
      });

      FirebaseMessaging.onMessage.listen((message) {
        debugPrint(
          'TOURVIA_FOREGROUND_NOTIFICATION: '
          '${message.notification?.title} | '
          '${message.notification?.body}',
        );
      });
    } catch (error) {
      debugPrint('TOURVIA FCM INIT ERROR: $error');
    }
  }
}
