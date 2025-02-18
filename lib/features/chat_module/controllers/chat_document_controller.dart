import 'dart:async';

import 'package:get/get.dart';
import 'package:junk_removal_provider/features/chat_module/models/chat_room_model.dart';

import '../helper/chat_helper.dart';
import '../repositories/chat_repository.dart';
import '../services/attachment_services.dart';
import 'chat_detail_controller.dart';

class ChatDocumentController extends GetxController {
  static ChatDocumentController instance = Get.find();
  final ChatRepository _chatRepository = ChatRepository();
  final getAttachment = AttachmentServices();

  // -- Variables
  var isUploading = false.obs; // Observing upload status

  //? ---------- Image
  Future<void> uploadDocument() async {
    try {
      final file = await getAttachment.pickPdf();
      if (file != null) {
        isUploading.value = true;
        // await Future.delayed(const Duration(seconds: 2));
        final chatRoomId =
            ChatDetailController.instance.chatRoomData.value.chatRoomId;
        await _chatRepository.sendDocumentMessage(
          chatRoomId: chatRoomId!,
          documentFilePath: file,
          documentName: file.path.split('/').last,
          localPath: file.path,
          messageType: MessageType.pdf,
        );
      }
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    } finally {
      isUploading.value = false;
    }
  }
}
