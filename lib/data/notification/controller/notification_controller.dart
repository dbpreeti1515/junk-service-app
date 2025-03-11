import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class NotificationController extends GetxController {
  Future<void> sendPushNotification({
    required String token,
    required String title,
    required String body,
  }) async {
    final String url = "https://us-central1-junk-removal-464c8.cloudfunctions.net/sendNotification";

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
        print('------Token After API Call: $token');
      } else {
        print("Failed to send notification: ${response.body}");
      }
    } catch (e) {
      print("Error sending notification: $e");
    }
  }
}
