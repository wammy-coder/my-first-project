import 'backend_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';

@pragma('vm:entry-point')
Future<void> tourviaFirebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  debugPrint(
    'TOURVIA BACKGROUND PUSH: '
    '${message.notification?.title ?? message.messageId}',
  );
}

class FirebasePushService {
  FirebasePushService._();

  static String? token;

  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    await Firebase.initializeApp();

    const androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const initSettings =
        InitializationSettings(android: androidInit);

    await _localNotifications.initialize(initSettings);

    FirebaseMessaging.onBackgroundMessage(
      tourviaFirebaseBackgroundHandler,
    );

    final messaging = FirebaseMessaging.instance;

    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    debugPrint(
      'TOURVIA FCM PERMISSION = '
      '${settings.authorizationStatus}',
    );

    token = await messaging.getToken();

    debugPrint('');
    debugPrint('==============================================');
    debugPrint('TOURVIA FCM TOKEN');
    debugPrint(token ?? 'TOKEN NOT AVAILABLE');
    debugPrint('==============================================');
    debugPrint('');

    messaging.onTokenRefresh.listen((newToken) async {
      token = newToken;
      debugPrint('TOURVIA NEW FCM TOKEN = $newToken');
      await BackendService.saveFcmToken(newToken);
    });

    FirebaseMessaging.onMessage.listen((message) async {
      debugPrint(
        'TOURVIA FOREGROUND PUSH = '
        '${message.notification?.title ?? 'Notification'} '
        '${message.notification?.body ?? ''}',
      );

      final notification = message.notification;

      if (notification != null) {
        const androidDetails = AndroidNotificationDetails(
          'tourvia_notifications',
          'TourVia Notifications',
          channelDescription:
              'TourVia booking, payment and travel notifications',
          importance: Importance.max,
          priority: Priority.high,
        );

        const details = NotificationDetails(
          android: androidDetails,
        );

        await _localNotifications.show(
          message.hashCode,
          notification.title ?? 'TourVia',
          notification.body ?? '',
          details,
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint(
        'TOURVIA PUSH OPENED = ${message.messageId}',
      );
    });
  }
}
