import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';

class ChatTypingController extends GetxController {
  static ChatTypingController instance = Get.find();

  BuildContext _context;
  ChatTypingController(this._context);

  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  RxBool isLoading = false.obs;

  // -- Error
  RxString errorMessage = ''.obs;

  Future<void> updateTypingStatus(String chatRoomId, bool isTyping) async {
    try {
      if (_auth.currentUser == null) return;
      String currentUserId = _auth.currentUser!.uid;
      //String currentUserId = "yR4VDVLtjVR99hteTpxENUx9KzP2";

      await _firestore.collection("ChatRoom").doc(chatRoomId).update({
        "typingStatus.$currentUserId": isTyping,
      });
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }

  Stream<String?> getTypingUser(String chatRoomId) {
    try {
      return _firestore.collection("ChatRoom").doc(chatRoomId).snapshots().map(
        (snapshot) {
          if (!snapshot.exists) return null;

          // Check the full document data
          Map<String, dynamic>? data = snapshot.data();

          if (data == null || !data.containsKey('typingStatus')) {
            print("typingStatus field missing in document");
            return null;
          }

          Map<String, dynamic>? typingStatus = data['typingStatus'];
          print("Typing Status Data: $typingStatus");

          if (typingStatus == null) return null;

          // Find a user who is typing (excluding the current user)
          for (var entry in typingStatus.entries) {
            if (entry.value == true && entry.key != _auth.currentUser!.uid) {
              print("User ${entry.key} is typing...");
              return "User is typing...";
            }
          }
          return null;
        },
      );
    } catch (error, stackTrace) {
      print("Error in getTypingUser: $error");
      ChatHelper.onErrorHandler(error, stackTrace);
      throw 'Error getting typing user: $error';
    }
  }
}
