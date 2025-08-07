import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_constant.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';

class ChatTypingController extends GetxController {
  static ChatTypingController instance = Get.find();

  // -- Variables
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  // -- Functions
  /// Update the typing status of the current user in a chat room.
  ///
  /// If the [isTyping] parameter is true, the current user is considered to be
  /// typing in the given chat room. If the [isTyping] parameter is false, the
  /// current user is considered to not be typing in the given chat room.
  ///
  /// The [chatRoomId] parameter is the ID of the chat room to update the typing
  /// status in.
  ///
  /// If the current user is not in the given chat room, this function does
  /// nothing.
  ///
  /// If there is an error, this function does nothing and does not throw an
  /// exception.
  Future<void> updateTypingStatus(String chatRoomId, bool isTyping) async {
    try {
      if (_auth.currentUser == null) return;
      String currentUserId = _auth.currentUser!.uid;
      await _firestore
          .collection(ChatConstant.chatRoom)
          .doc(chatRoomId)
          .update({"typingStatus.$currentUserId": isTyping});
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }

  /// Stream of a string describing the typing status of another user in a
  /// chat room, or null if there are no users typing.
  ///
  /// The string will be "User is typing..." if another user is typing in the
  /// given chat room.
  ///
  /// If the current user is typing, this will not be reflected in the returned
  /// string.
  ///
  /// The stream will be null if the current user is not in the given chat room.
  ///
  /// The stream will be null if there is an error.
  ///
  /// The stream will be null if the given chat room does not exist.
  ///
  /// The stream will be null if the chat room does not have a 'typingStatus'
  /// field.
  ///
  /// The stream will be null if the 'typingStatus' field is not a Map<String,
  /// dynamic>.
  Stream<String?> getTypingUser(String chatRoomId) {
    try {
      return _firestore
          .collection(ChatConstant.chatRoom)
          .doc(chatRoomId)
          .snapshots()
          .map(
        (snapshot) {
          if (!snapshot.exists) return null;

          Map<String, dynamic>? data = snapshot.data();

          if (data == null || !data.containsKey('typingStatus')) {
            return null;
          }

          Map<String, dynamic>? typingStatus = data['typingStatus'];

          if (typingStatus == null) return null;

          // Find a user who is typing (excluding the current user)
          for (var entry in typingStatus.entries) {
            if (entry.value == true && entry.key != _auth.currentUser!.uid) {
              return "User is typing...";
            }
          }
          return null;
        },
      );
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
      throw 'Error getting typing user: $error';
    }
  }
}
