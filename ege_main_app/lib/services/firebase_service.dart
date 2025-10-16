import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  FirebaseFirestore? _fireStore;

  /// Get FireStore instance safely
  FirebaseFirestore? get fireStore {
    try {
      if (Firebase.apps.isNotEmpty) {
        _fireStore ??= FirebaseFirestore.instance;
        return _fireStore;
      }
      return null;
    } catch (e) {
      print('Error getting Firestore instance: $e');
      return null;
    }
  }

  /// Check if Firebase is initialized
  bool get isFirebaseInitialized {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Initialize local notifications
  Future<void> initializeNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(initSettings);
  }

  /// Show local notification
  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        'product_notifications',
        'Product Notifications',
        channelDescription: 'Notifications for product updates',
        importance: Importance.high,
        priority: Priority.high,
        showWhen: true,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        notificationDetails,
        payload: payload,
      );

      print('Notification shown: $title');
    } catch (e) {
      print('Error showing notification: $e');
    }
  }

  /// Store product notification in Firebase and show notification
  Future<bool> storeProductNotification({
    required String productId,
    required String productName,
    Map<String, dynamic>? additionalData,
    bool showNotification = true,
  }) async {
    try {
      if (!isFirebaseInitialized) {
        print('Firebase is not initialized');
        return false;
      }

      final db = fireStore;
      if (db == null) {
        print('Firestore instance is null');
        return false;
      }

      final data = {
        'productId': productId,
        'productName': productName,
        'timestamp': FieldValue.serverTimestamp(),
        if (additionalData != null) ...additionalData,
      };

      await db.collection('product_notifications').add(data);
      print('Product notification stored successfully in Firebase');

      // Show local notification
      if (showNotification) {
        await this.showNotification(
          title: 'Product Notification Sent! 🎉',
          body: 'Your product "$productName" has been notified successfully.',
          payload: productId,
        );
      }

      return true;
    } catch (e) {
      print('Error storing product notification: $e');
      return false;
    }
  }

  // /// Get all product notifications from Firebase
  // Future<List<Map<String, dynamic>>> getProductNotifications() async {
  //   try {
  //     if (!isFirebaseInitialized) {
  //       print('Firebase is not initialized');
  //       return [];
  //     }
  //
  //     final db = firestore;
  //     if (db == null) {
  //       print('Firestore instance is null');
  //       return [];
  //     }
  //
  //     final snapshot = await db
  //         .collection('product_notifications')
  //         .orderBy('timestamp', descending: true)
  //         .get();
  //
  //     return snapshot.docs.map((doc) {
  //       final data = doc.data();
  //       data['id'] = doc.id;
  //       return data;
  //     }).toList();
  //   } catch (e) {
  //     print('Error getting product notifications: $e');
  //     return [];
  //   }
  // }
  //
  // /// Test Firebase connection
  // Future<void> testFirebaseConnection() async {
  //   try {
  //     print('Testing Firebase connection...');
  //     print('Firebase initialized: $isFirebaseInitialized');
  //
  //     if (isFirebaseInitialized) {
  //       final db = firestore;
  //       if (db != null) {
  //         print('Firestore instance obtained successfully');
  //
  //         // Try to read from a test collection
  //         final testDoc = await db.collection('test').doc('connection').get();
  //         print('Firebase connection test successful');
  //       } else {
  //         print('Failed to get Firestore instance');
  //       }
  //     } else {
  //       print('Firebase is not initialized');
  //     }
  //   } catch (e) {
  //     print('Firebase connection test failed: $e');
  //   }
  // }
}
