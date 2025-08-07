import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';

import '../models/chat_room_model.dart';
import '../repositories/chat_repository.dart';
import 'chat_detail_controller.dart';

class ChatImageController extends GetxController {
  static ChatImageController instance = Get.find();

  final ChatRepository _chatRepository = ChatRepository();

  // -- Variables
  var selectedImage = Rxn<File>(); // Use Rxn for nullable reactive
  var isUploading = false.obs; // Observing upload status
  RxBool isImageUploading = false.obs;

  //? ---------- Image
  Future<void> uploadImageFile(File file) async {
    isImageUploading.value = true;
    try {
      Get.back();
      final chatRoomId =
          ChatDetailController.instance.chatRoomData.value.chatRoomId;
      await _chatRepository.sendMessage(
        chatRoomId: chatRoomId!,
        textMessage: '',
        imageFilePath: file,
        messageType: MessageType.image,
      );
    } catch (e) {
      print('Error uploading image: $e');
    } finally {
      isImageUploading.value = false;
    }
  }
}
