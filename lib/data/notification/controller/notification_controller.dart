import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'dart:convert';
import '../../../features/notification/model/notification_model.dart';

class NotificationController extends GetxController {
  final CurrentUserController currentUserController = Get.find();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  void fetchNotifications() {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null || userId.isEmpty) {
      print('UserId is null or empty, cannot fetch notifications');
      return;
    }

    final Map<String, NotificationModel> allNotifs = {};

    // Listen for user-targeted notifications
    _firestore
        .collection('notifications')
        .where('receiverId', arrayContains: userId)
        .snapshots()
        .listen((snapshot) {
      for (var doc in snapshot.docs) {
        final data = doc.data();
        allNotifs[doc.id] = NotificationModel.fromJson(data);
      }
      final sortedList = allNotifs.values.toList()
        ..sort((a, b) {
          final aDate = DateTime.tryParse(a.createdAt ?? '') ?? DateTime(1970);
          final bDate = DateTime.tryParse(b.createdAt ?? '') ?? DateTime(1970);
          return bDate.compareTo(aDate); // Descending order
        });
      notifications.assignAll(sortedList);
    }, onError: (e) {
      print('Error in user-targeted notifications stream: $e');
    });

    // Listen for admin notificationsnt
    _firestore
        .collection('notifications')
        .where('sentBy', isEqualTo: 'admin')
        .snapshots()
        .listen((snapshot) {
      for (var doc in snapshot.docs) {
        final data = doc.data();
        allNotifs[doc.id] = NotificationModel.fromJson(data);
      }
      final sortedList = allNotifs.values.toList()
        ..sort((a, b) {
          final aDate = DateTime.tryParse(a.createdAt ?? '') ?? DateTime(1970);
          final bDate = DateTime.tryParse(b.createdAt ?? '') ?? DateTime(1970);
          return bDate.compareTo(aDate);
        });
      notifications.assignAll(sortedList);
    }, onError: (e) {
      print('Error in admin notifications stream: $e');
    });
  }

  Future<void> sendPushNotification({
    required String token,
    required String title,
    required String body,
    String? senderId,
    List<String>? receiverId,
    String? sentBy,
    bool? isChat = false,
    bool saveToFirestore = true, // Added parameter with default true
  }) async {
    final String url =
        "https://us-central1-junk-removal-464c8.cloudfunctions.net/sendNotification";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "token": token,
          "title": title,
          "body": body,
        }),
      );

      if (response.statusCode == 200) {
        print("------Notification sent successfully!");
        print("------Response: ${response.body}");
        print("------Title: $title");
        print("------BODY: $body");
        print('------Token After API Call: $token');

        // Storing the notifications
        if (isChat == true || !saveToFirestore) {
          return;
        } else {
          await saveNotificationData(
            senderId: senderId,
            receiverId: receiverId,
            title: title,
            body: body,
            sentBy: sentBy,
          );
        }
      } else {
        print("Failed to send notification: ${response.body}");
      }
    } catch (e) {
      print("Error sending notification: $e");
    }
  }

  Future<void> saveNotificationData({
    String? senderId,
    List<String>? receiverId,
    required String title,
    required String body,
    String? sentBy,
  }) async {
    try {
      final docRef = _firestore.collection('notifications').doc();

      await docRef.set({
        'id': docRef.id,
        'senderId': senderId,
        'receiverId': receiverId,
        'title': title,
        'message': body,
        'createdAt': DateTime.now().toIso8601String(),
        'sentBy': sentBy,
      });
      print("------Notification saved successfully!");
    } catch (e) {
      print("Error saving notification: $e");
    }
  }
}
