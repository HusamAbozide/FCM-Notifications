import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:recepies_app/main.dart';

class FirebaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();
    String? token = await _firebaseMessaging.getToken();
    print("Firebase Messaging Token: $token");

    subscribeToTopic("all");

    initPushNotification();
  }

  void handleMessage(RemoteMessage? message) async {
    if (message == null) return;

    final type = message.data['type'];

    if (message.data.containsKey('subscribeToTopic')) {
      final topic = message.data['subscribeToTopic'];
      await FirebaseMessaging.instance.subscribeToTopic(topic);
      print("Subscribed to topic: $topic");
      return;
    }

    if (message.data.containsKey("unsubscribeToTopic")) {
      final topic = message.data["unsubscribeToTopic"];
      await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
      print("Unsubscribed from topic: $topic");
      return;
    }

    switch (type) {
      case 'normal':
        print('Normal notification received');
        break;

      case 'favorite':
        navigationKey.currentState?.pushNamed(
          '/favorites_screen',
          arguments: message,
        );
        break;

      default:
        print('Unknown notification type: $type');
    }
  }

  Future initPushNotification() async {
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      handleMessage(message);

      // final notification = message.notification;
      // if (notification != null) {
      //   final title = notification.title ?? 'No title';
      //   final body = notification.body ?? 'No body';

      //   ScaffoldMessenger.of(navigationKey.currentContext!).showSnackBar(
      //     SnackBar(
      //       content: Text('$title\n$body'),
      //       duration: const Duration(seconds: 4),
      //       behavior: SnackBarBehavior.floating,
      //     ),
      //   );
      // }

      final notification = message.notification;
      if (notification != null) {
        showDialog(
          context: navigationKey.currentContext!,
          builder: (_) => AlertDialog(
            title: Text(notification.title ?? 'Notification'),
            content: Text(notification.body ?? ''),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(navigationKey.currentContext!),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    });
  }

  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
    print("Subscribed to topic: $topic");
  }
}
