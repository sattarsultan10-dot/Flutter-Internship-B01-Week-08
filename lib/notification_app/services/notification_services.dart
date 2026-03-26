import 'package:advance_firebase_realtime_apps/notification_app/main.dart';
import 'package:advance_firebase_realtime_apps/notification_app/pages/chat_page.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // 🔐 Permission
    await _messaging.requestPermission();

    // 📱 Token
    String? token = await _messaging.getToken();
    print("FCM Token: $token");

    // 🔧 Local notification init
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
    );

    await _localNotifications.initialize(settings: initSettings);

    // 📩 Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showNotification(message);
    });

    // 👉 Notification click (background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      handleNavigation(message);
    });

    // 👉 App opened from terminated state
    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();

    if (initialMessage != null) {
      handleNavigation(initialMessage);
    }
  }

  Future<void> showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'channel_id',
          'channel_name',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await _localNotifications.show(
      id: 0,
      title: message.notification?.title ?? "No Title",
      body: message.notification?.body ?? "No Body",
      notificationDetails: details,
    );
  }

  void handleNavigation(RemoteMessage message) {
    String? type = message.data["type"];

    if (type == "chat") {
      String chatId = message.data["chatId"];

      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (context) => ChatPage(chatId: chatId)),
      );
    }
  }
}
