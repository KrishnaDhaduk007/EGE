import 'package:ege_main_app/config.dart';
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
const String _farmerActionAccept = 'ACCEPT';
const String _farmerActionReject = 'REJECT';
const String _farmerIosCategoryOrderActions = 'ORDER_ACTIONS';

@pragma('vm:entry-point')
Future<void> farmerFirebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

final FlutterLocalNotificationsPlugin farmerLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel farmerHighImportanceChannel = AndroidNotificationChannel(
  'high_importance_channel',
  'High Importance Notifications',
  description: 'Used for important notifications.',
  importance: Importance.high,
);

void farmerHandleNotificationNavigation(Map<String, dynamic> data) {
  final route = data['route'];
  if (route == null) return;
  switch (route) {
    case 'order_detail':
      final orderId = data['orderId'];
      // TODO: Get.toNamed('/orderDetail', arguments: {'orderId': orderId});
      break;
    case 'my_orders':
      // TODO: Get.to(() => MyOrderScreen());
      break;
    case 'product_requests':
      // TODO: Navigate to a product requests screen or detail
      // Example: Get.toNamed('/productRequests');
      break;
    default:
      break;
  }
}

void _farmerOnAccept(Map<String, dynamic> data) {
  debugPrint('Notification action: ACCEPT with data: $data');
  // TODO: Implement accept action, e.g., confirm order via API and navigate
  farmerHandleNotificationNavigation(data);
}

void _farmerOnReject(Map<String, dynamic> data) {
  debugPrint('Notification action: REJECT with data: $data');
  // TODO: Implement reject action, e.g., decline order via API
}

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  
  // Set flavor first
  AppConfig.appFlavor = AppFlavor.farmer;
  
  // Initialize storage and Firebase in parallel
  await Future.wait([
    GetStorage.init(),
    Firebase.initializeApp(),
  ]);

  if (!kIsWeb) {
    // Farmer background handler
    FirebaseMessaging.onBackgroundMessage(farmerFirebaseMessagingBackgroundHandler);

    // Initialize local notifications (reuse globals from main.dart)
    const AndroidInitializationSettings initAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    final DarwinInitializationSettings initIOS = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: <DarwinNotificationCategory>[
        DarwinNotificationCategory(
          _farmerIosCategoryOrderActions,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(
              _farmerActionAccept,
              'Accept',
              options: {DarwinNotificationActionOption.foreground},
            ),
            DarwinNotificationAction.plain(
              _farmerActionReject,
              'Reject',
              options: {DarwinNotificationActionOption.destructive},
            ),
          ],
        ),
      ],
    );
    final InitializationSettings initSettings = InitializationSettings(android: initAndroid, iOS: initIOS);
    await farmerLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final payload = response.payload;
        Map<String, dynamic> data = {};
        if (payload != null && payload.isNotEmpty) {
          try {
            data = Map<String, dynamic>.from(jsonDecode(payload));
          } catch (_) {}
        }
        if (response.actionId == _farmerActionAccept) {
          _farmerOnAccept(data);
          return;
        }
        if (response.actionId == _farmerActionReject) {
          _farmerOnReject(data);
          return;
        }
        farmerHandleNotificationNavigation(data);
      },
    );

    await farmerLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(farmerHighImportanceChannel);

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

    // Subscribe to topic asynchronously (don't block app start)
    FirebaseMessaging.instance.subscribeToTopic('product-requests').then((_) {
      debugPrint('Subscribed to topic: product-requests');
    }).catchError((e) {
      debugPrint('Topic subscribe failed: $e');
      debugPrint('This may happen if Google Play Services is unavailable.');
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      final android = message.notification?.android;
      if (notification != null) {
        farmerLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              farmerHighImportanceChannel.id,
              farmerHighImportanceChannel.name,
              channelDescription: farmerHighImportanceChannel.description,
              icon: android?.smallIcon,
              importance: Importance.high,
              priority: Priority.high,
              actions: <AndroidNotificationAction>[
                AndroidNotificationAction(
                  _farmerActionAccept,
                  'Accept',
                ),
                AndroidNotificationAction(
                  _farmerActionReject,
                  'Reject',
                  cancelNotification: true,
                ),
              ],
            ),
            iOS: DarwinNotificationDetails(
              categoryIdentifier: _farmerIosCategoryOrderActions,
            ),
          ),
          payload: jsonEncode(message.data),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      farmerHandleNotificationNavigation(message.data);
    });

    final initialMsg = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMsg != null) {
      farmerHandleNotificationNavigation(initialMsg.data);
    }
  }

  runApp(const MyApp());
}
