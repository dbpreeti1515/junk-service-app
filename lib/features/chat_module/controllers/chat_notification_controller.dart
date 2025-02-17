import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatNotificationController extends GetxController {
  static ChatNotificationController instance = Get.find();

  Future<void> sendNotification(
      {required String fcmToken,
      required String userId,
      required String messageContent}) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
          'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));

      request.body = json.encode({
        "token": fcmToken,
        "userId": userId,
        "notificationType": "message",
        "messageContent": messageContent
      });

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
      } else {}
    } catch (e) {}
  }
}
