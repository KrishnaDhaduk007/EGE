import 'package:ege_main_app/config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/main.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:convert';

// Notification action constants
const String _deliveryActionAccept = 'ACCEPT';
const String _deliveryActionReject = 'REJECT';
const String _deliveryIosCategoryOrderActions = 'ORDER_ACTIONS';

@pragma('vm:entry-point')
Future<void> deliveryFirebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

final FlutterLocalNotificationsPlugin deliveryLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel deliveryHighImportanceChannel = AndroidNotificationChannel(
  'high_importance_channel',
  'High Importance Notifications',
  description: 'Used for important notifications.',
  importance: Importance.high,
);

void deliveryHandleNotificationNavigation(Map<String, dynamic> data) {
  final route = data['route'];
  if (route == null) return;
  // TODO: implement delivery navigation routes
}

void _deliveryOnAccept(Map<String, dynamic> data) {
  debugPrint('Delivery notification action: ACCEPT with data: $data');
  deliveryHandleNotificationNavigation(data);
}

void _deliveryOnReject(Map<String, dynamic> data) {
  debugPrint('Delivery notification action: REJECT with data: $data');
}

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  
  AppConfig.appFlavor = AppFlavor.delivery;
  
  // Initialize storage and Firebase in parallel
  await Future.wait([
    GetStorage.init(),
    Firebase.initializeApp(),
  ]);
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(deliveryFirebaseMessagingBackgroundHandler);

    const AndroidInitializationSettings initAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    final DarwinInitializationSettings initIOS = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: <DarwinNotificationCategory>[
        DarwinNotificationCategory(
          _deliveryIosCategoryOrderActions,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(
              _deliveryActionAccept,
              'Accept',
              options: {DarwinNotificationActionOption.foreground},
            ),
            DarwinNotificationAction.plain(
              _deliveryActionReject,
              'Reject',
              options: {DarwinNotificationActionOption.destructive},
            ),
          ],
        ),
      ],
    );
    final InitializationSettings initSettings = InitializationSettings(android: initAndroid, iOS: initIOS);
    await deliveryLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final payload = response.payload;
        Map<String, dynamic> data = {};
        if (payload != null && payload.isNotEmpty) {
          try {
            data = Map<String, dynamic>.from(jsonDecode(payload));
          } catch (_) {}
        }
        if (response.actionId == _deliveryActionAccept) {
          _deliveryOnAccept(data);
          return;
        }
        if (response.actionId == _deliveryActionReject) {
          _deliveryOnReject(data);
          return;
        }
        deliveryHandleNotificationNavigation(data);
      },
    );

    await deliveryLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(deliveryHighImportanceChannel);

    final messaging = FirebaseMessaging.instance;
    
    // Request permissions without waiting
    messaging.requestPermission(alert: true, badge: true, sound: true);
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, badge: true, sound: true,
    );

    // Get FCM token asynchronously (don't block app start)
    messaging.getToken().then((token) {
      debugPrint('FCM Token: $token');
    }).catchError((e) {
      debugPrint('Failed to get FCM token: $e');
      debugPrint('This may happen if Google Play Services is unavailable.');
    });
    
    // Listen to token refresh
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      debugPrint('FCM Token refreshed: $newToken');
    }).onError((error) {
      debugPrint('FCM Token refresh error: $error');
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      final android = message.notification?.android;
      if (notification != null) {
        deliveryLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              deliveryHighImportanceChannel.id,
              deliveryHighImportanceChannel.name,
              channelDescription: deliveryHighImportanceChannel.description,
              icon: android?.smallIcon,
              importance: Importance.high,
              priority: Priority.high,
              actions: <AndroidNotificationAction>[
                AndroidNotificationAction(
                  _deliveryActionAccept,
                  'Accept',
                ),
                AndroidNotificationAction(
                  _deliveryActionReject,
                  'Reject',
                  cancelNotification: true,
                ),
              ],
            ),
            iOS: DarwinNotificationDetails(
              categoryIdentifier: _deliveryIosCategoryOrderActions,
            ),
          ),
          payload: jsonEncode(message.data),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      deliveryHandleNotificationNavigation(message.data);
    });

    final initialMsg = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMsg != null) {
      deliveryHandleNotificationNavigation(initialMsg.data);
    }
  }

  runApp(const MyApp());
}
