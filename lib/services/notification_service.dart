import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    // 🔐 Request permission (iOS + Android 13+)
    await _messaging.requestPermission();

    // 🔑 Get FCM token
    final token = await _messaging.getToken();
    debugPrint('🔥 FCM TOKEN: $token');

    // 📩 Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📨 Foreground message: ${message.notification?.title}');
    });
  }
}
