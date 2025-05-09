import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../../main.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  // Flag to prevent duplicate notifications
  bool isNotificationAlreadyShown = false;
  Future<void> initialize() async {
    print("[DEBUG] Initializing Firebase...");
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    print("[DEBUG] Firebase initialized.");
    print("[DEBUG] Requesting notification permissions...");
    await _requestPermission();
    print("[DEBUG] Initializing local notifications...");
    await _initializeLocalNotifications();
    print("[DEBUG] Setting up foreground notification handler...");
    setupForegroundNotificationHandler();
    print("[DEBUG] Setting up background notification handler...");
    _setupBackgroundNotificationHandler();
    print("[DEBUG] Setting up token refresh handler...");
    _setupTokenRefreshHandler();
    print("[DEBUG] Handling notifications in terminated state...");
    _handleTerminatedNotification();
    print("[DEBUG] Notification service initialization complete.");
  }

  Future<void> _requestPermission() async {
    await Future.delayed(Duration(milliseconds: 500));
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print(
        "[DEBUG] Notification permission status: ${settings.authorizationStatus}");
    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      print("[DEBUG] User declined or has not accepted permissions.");
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInitializationSettings =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );
    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );
    print("[DEBUG] Initializing FlutterLocalNotificationsPlugin...");
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print("[DEBUG] Notification tapped: ${response.payload}");
        _handleNotificationTap(response);
      },
    );
  }

  void setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("[DEBUG] Foreground notification received: ${message.data}");
      // Only show manual notification if the message does NOT already have a "notification" payload

      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      if (notification != null && android != null) {
        showNotification(
            {"title": notification.title, "body": notification.body});
      } else {
        print(
            "[DEBUG] iOS will handle notification display, skipping manual notification.");
      }
    });
  }

  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print("[DEBUG] Background notification received: ${message.messageId}");
  }

  Future<void> showNotification(Map<String, dynamic> message) async {
    print("[DEBUG] New Notification Received: $message");
    // Retrieve user session from local storage

    String messageTitle = message['title'] ?? 'No Title';
    String messageContent = message['body'] ?? 'No Content';

    const AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'default_channel',
      'Default',
      channelDescription: 'Default notification channel',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      sound: "default",
    );
    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      messageTitle,
      messageContent,
      notificationDetails,
    );
  }

  void _handleNotificationTap(NotificationResponse response) {
    print("[DEBUG] Handling notification tap...");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNotificationScreen();
    });
  }

  void _navigateToNotificationScreen() {
    final context = navigatorKey.currentContext;
    if (context != null) {
      print("[DEBUG] Navigating to the notification screen.");
      // Get.to(NotificationDetails());
    } else {
      print("[DEBUG] Navigator context is null, cannot navigate.");
    }
  }

  Future<String> getToken() async {
    String token = await _firebaseMessaging.getToken() ?? '';
    print("[DEBUG] FCM Token retrieved: $token");
    return token;
  }

  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("[DEBUG] Token refreshed: $newToken");
    });
  }

  void _handleTerminatedNotification() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print("[DEBUG] Notification opened from terminated state: ${message.data}");
        _navigateToNotificationScreen();
      }
    });
  }

  /// FCM Topic Subscription For EIR-CODE
  // void subscribeToEircodeTopic(String eircode) {
  //   if (eircode.length >= 3) {
  //     String topic = "eircode_${eircode.substring(0, 3)}";
  //     FirebaseMessaging.instance.subscribeToTopic(topic);
  //     print("Subscribed to topic: $topic");
  //   } else {
  //     print("Invalid Eircode: Cannot subscribe.");
  //   }
  // }
  //
  // void updateEircodeSubscription(String oldEircode, String newEircode) {
  //   if (oldEircode.length >= 3) {
  //     FirebaseMessaging.instance.unsubscribeFromTopic("eircode_${oldEircode.substring(0, 3)}");
  //     print("Unsubscribed from old topic: eircode_${oldEircode.substring(0, 3)}");
  //   }
  //   subscribeToEircodeTopic(newEircode);
  // }


  /// FCM TOPIC FOR GEO LOCATION
  void subscribeToGeoFenceTopic(double providerLat, double providerLon, double radiusInKm) {
    String topic = "geo_${providerLat}_${providerLon}_${radiusInKm.toInt()}";

    // Subscribe the provider to the geo-location topic
    FirebaseMessaging.instance.subscribeToTopic(topic);
    print("Subscribed to geo-location topic: $topic");
  }

  void updateGeoFenceSubscription(
      double oldLat, double oldLon, double oldRadius,
      double newLat, double newLon, double newRadius) {

    // Unsubscribe from the old geo-location topic
    String oldTopic = "geo_${oldLat}_${oldLon}_${oldRadius.toInt()}";
    FirebaseMessaging.instance.unsubscribeFromTopic(oldTopic);
    print("Unsubscribed from old topic: $oldTopic");

    // Subscribe to the new geo-location topic
    String newTopic = "geo_${newLat}_${newLon}_${newRadius.toInt()}";
    subscribeToGeoFenceTopic(newLat, newLon, newRadius);
  }
}
