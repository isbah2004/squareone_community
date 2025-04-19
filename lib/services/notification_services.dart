import 'dart:developer';

import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/notification.dart';
import 'package:squareone_community/services/payload_action_services.dart';

class PushNotification {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static String fcmToken = '';
  static Future<void> getToken() async {
    String? token = await messaging.getToken();
    if (token != null) {
      fcmToken = token;

      messaging.onTokenRefresh.listen((event) {
        fcmToken = event;
      });
    }

    log('token: $fcmToken');
  }

  static void requestNotificationPermission() async {
    NotificationSettings settings =
        await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // debugPrint('User authorized');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      // debugPrint('User provisional');
    } else {
      // debugPrint('User declined');
      Future.delayed(const Duration(seconds: 3), () {
        AppSettings.openAppSettings(type: AppSettingsType.notification);
      });
    }
  }

  static startListeningForNewNotification(BuildContext context) async {
    FirebaseMessaging.instance.getInitialMessage().then(
      (RemoteMessage? message) {
        if (message != null) {}
      },
    );
    FirebaseMessaging.onMessage.listen((RemoteMessage? message) {
      if (message != null) {
        // log(
        //   'Message received in foreground: ${message.notification?.title}, ${message.notification?.body},${message.data['identifier']}, ${message.sentTime}',
        // );
        // debugPrint('Message data: ${message.data}');

        showNotification(message.notification);
      }
      if (message != null) {
        const AndroidInitializationSettings initializationSettingsAndroid =
            AndroidInitializationSettings('@mipmap/ic_launcher');
        DarwinInitializationSettings darwinInitializationSettings =
            const DarwinInitializationSettings();
        InitializationSettings initializationSettings = InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: darwinInitializationSettings,
        );
        flutterLocalNotificationsPlugin.initialize(initializationSettings);
      }

      showNotification(message!.notification);
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage? message) {
      if (message != null) {
         log(message.data.toString());
        NotificationModel notification =
            NotificationModel.fromJson(message.data);

        // Check if the user is logged in
        final userProvider = Provider.of<UserProvider>(
            navigatorKey.currentContext??context,
            listen: false);

        if (userProvider.user != null) {
          // User is logged in, handle the notification

         
          PayloadActions.onNotificationOpened(
              notification, navigatorKey.currentContext!);
        } else {
          // User is not logged in, redirect to login screen
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (context) => LoginScreen(),
            ),
          );
        }
      }
    });
  }

  static Future<void> showNotification(RemoteNotification? notification) async {
    if (notification == null) return;

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );
    DarwinNotificationDetails iosInitializationSettings =
        const DarwinNotificationDetails();
    NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosInitializationSettings,
    );

    await flutterLocalNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      notification.body,
      platformDetails,
    );
  }

  static Future<void> enableIOSNotifications() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static foregroundMessage() async {
    await messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }
}
