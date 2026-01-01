import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseCrashlytics crashlytics = FirebaseCrashlytics.instance;
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static FirebaseStorage storage = FirebaseStorage.instance;

  static Future<void> initialize() async {
    // Request notification permission (iOS & Android 13+)
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (kDebugMode) {
      print('Notification permission: ${settings.authorizationStatus}');
    }

    // Set up FCM foreground handler (in main.dart or here)
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Crashlytics: Record non-fatal errors
    FlutterError.onError = (errorDetails) {
      crashlytics.recordFlutterFatalError(errorDetails);
    };

    // Pass uncaught errors to Crashlytics
    PlatformDispatcher.instance.onError = (error, stack) {
      crashlytics.recordError(error, stack, fatal: true);
      return true;
    };

    // Analytics: Set user properties if logged in
    if (FirebaseAuth.instance.currentUser != null) {
      await _setUserAnalytics();
    }
  }

  static Future<void> _setUserAnalytics() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await analytics.setUserId(user.uid);
      await analytics.setUserProperty(name: 'email_domain', value: user.email?.split('@').last);
      await crashlytics.setUserIdentifier(user.uid);
    }
  }

  static void logEvent(String name, [Map<String, dynamic>? parameters]) {
    analytics.logEvent(name: name, parameters: parameters);
  }

  static void _handleForegroundMessage(RemoteMessage message) {
    // Show local notification or update UI
    if (kDebugMode) {
      print('FCM Message: ${message.notification?.title}');
    }
  }

  // Collections references (easy access)
  static CollectionReference usersRef = FirebaseFirestore.instance.collection('users');
  static CollectionReference postsRef = FirebaseFirestore.instance.collection('posts');
  static CollectionReference threadsRef = FirebaseFirestore.instance.collection('forum_threads');
  static CollectionReference jobsRef = FirebaseFirestore.instance.collection('jobs');
  static CollectionReference eventsRef = FirebaseFirestore.instance.collection('events');
  static CollectionReference notificationsRef = FirebaseFirestore.instance.collection('notifications');
}