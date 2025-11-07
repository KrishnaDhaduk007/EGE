import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:convert';

// Notification action constants
const String _customerActionAccept = 'ACCEPT';
const String _customerActionReject = 'REJECT';
const String _customerIosCategoryOrderActions = 'ORDER_ACTIONS';

// customer_app
@pragma('vm:entry-point')
Future<void> customerFirebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

final FlutterLocalNotificationsPlugin customerLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel customerHighImportanceChannel = AndroidNotificationChannel(
  'high_importance_channel',
  'High Importance Notifications',
  description: 'Used for important notifications.',
  importance: Importance.high,
);

void customerHandleNotificationNavigation(Map<String, dynamic> data) {
  final route = data['route'];
  if (route == null) return;
  // TODO: implement customer navigation routes
}

void _customerOnAccept(Map<String, dynamic> data) {
  debugPrint('Customer notification action: ACCEPT with data: $data');
  customerHandleNotificationNavigation(data);
}

void _customerOnReject(Map<String, dynamic> data) {
  debugPrint('Customer notification action: REJECT with data: $data');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  
  AppConfig.appFlavor = AppFlavor.customer;

  if (kIsWeb) {
    // Initialize Firebase with options only for web
    await GetStorage.init();
  } else {
    // Initialize storage and Firebase in parallel for mobile
    await Future.wait([
      GetStorage.init(),
      Firebase.initializeApp(),
    ]);
  }
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(
        customerFirebaseMessagingBackgroundHandler);

    const AndroidInitializationSettings initAndroid = AndroidInitializationSettings(
        '@mipmap/ic_launcher');
    final DarwinInitializationSettings initIOS = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: <DarwinNotificationCategory>[
        DarwinNotificationCategory(
          _customerIosCategoryOrderActions,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(
              _customerActionAccept,
              'Accept',
              options: {DarwinNotificationActionOption.foreground},
            ),
            DarwinNotificationAction.plain(
              _customerActionReject,
              'Reject',
              options: {DarwinNotificationActionOption.destructive},
            ),
          ],
        ),
      ],
    );
    final InitializationSettings initSettings = InitializationSettings(
        android: initAndroid, iOS: initIOS);
    await customerLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final payload = response.payload;
        Map<String, dynamic> data = {};
        if (payload != null && payload.isNotEmpty) {
          try {
            data = Map<String, dynamic>.from(jsonDecode(payload));
          } catch (_) {}
        }
        if (response.actionId == _customerActionAccept) {
          _customerOnAccept(data);
          return;
        }
        if (response.actionId == _customerActionReject) {
          _customerOnReject(data);
          return;
        }
        customerHandleNotificationNavigation(data);
      },
    );

    await customerLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(customerHighImportanceChannel);

    final messaging = FirebaseMessaging.instance;
    
    // Request permissions without waiting
    messaging.requestPermission(alert: true, badge: true, sound: true);
    FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true, badge: true, sound: true,
    );

    // Get FCM token asynchronously (don't block app start)
    messaging.getToken().then((token) {
      debugPrint('FCM Token: $token');
    }).catchError((e) {
      debugPrint('Failed to get FCM token: $e');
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
        customerLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              customerHighImportanceChannel.id,
              customerHighImportanceChannel.name,
              channelDescription: customerHighImportanceChannel.description,
              icon: android?.smallIcon,
              importance: Importance.high,
              priority: Priority.high,
              actions: <AndroidNotificationAction>[
                AndroidNotificationAction(
                  _customerActionAccept,
                  'Accept',
                ),
                AndroidNotificationAction(
                  _customerActionReject,
                  'Reject',
                  cancelNotification: true,
                ),
              ],
            ),
            iOS: DarwinNotificationDetails(
              categoryIdentifier: _customerIosCategoryOrderActions,
            ),
          ),
          payload: jsonEncode(message.data),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      customerHandleNotificationNavigation(message.data);
    });

    final initialMsg = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMsg != null) {
      customerHandleNotificationNavigation(initialMsg.data);
    }
  }

  runApp(const MyApp());
}