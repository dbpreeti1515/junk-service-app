import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../features/notification/model/notification_model.dart';

class NotificationController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    fetchNotifications().then((value) {
      notifications.assignAll(value.cast<NotificationModel>());
    });
  }

  Future<void> sendPushNotification({
    required String token,
    required String title,
    required String body,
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
      } else {
        print("Failed to send notification: ${response.body}");
      }
    } catch (e) {
      print("Error sending notification: $e");
    }
  }

  /// Fetching all notification from admin

  var notifications = <NotificationModel>[].obs;

  Future<List<Object>> fetchNotifications() async {
    try {
      final firestore = FirebaseFirestore.instance;
      final snapshot = await firestore.collection('notifications').get();

      final notifications = snapshot.docs.map((doc) {
        final data = doc.data();
        // log("---------Notification---->${data.toString()}");
        return NotificationModel.fromJson(data);
      }).toList();

      return notifications;
    } catch (e) {
      print('Error fetching notifications: $e');
      return [];
    }
  }
}
