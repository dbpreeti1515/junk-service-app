import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:junk_removal_provider/features/chat_module/controllers/chat_typing_controller.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_text.dart';
import '../../controllers/chat_detail_controller.dart';
import '../../controllers/chat_document_controller.dart';
import '../../services/attachment_services.dart';
import 'full_screen_image_viewer.dart';

class ChatBottomBar extends StatelessWidget {
  const ChatBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final typingController = Get.put(ChatTypingController(context));
    Timer? _typingTimer;

    return GetBuilder<ChatDetailController>(builder: (controller) {
      bool isBlocked = controller.isBlocked.value;
      bool isBlockedMe = controller.isBlockedByOppositeUser.value;
      final chatRoom = controller.chatRoomData.value;

      return Container(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.01,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F9FC),
          border: Border(
            top: BorderSide(color: Colors.grey.shade300),
          ),
        ),
        child: Obx(
          () => Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isBlocked || isBlockedMe) ...[
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.014,
                  ),
                  child: ChatText(
                    text: isBlocked
                        ? "Unblock user to send message"
                        : "You are blocked by opposite user",
                    color: Colors.grey,
                    fontSize: width * 0.040,
                  ),
                )
              ] else ...[
                Expanded(
                  child: TextField(
                    controller: controller.messageController,
                    decoration: InputDecoration(
                      hintText: "Message...",
                      hintStyle: GoogleFonts.poppins(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                    onSubmitted: (value) => controller.sendMessage(context),
                    onChanged: (text) {
                      typingController.updateTypingStatus(
                        chatRoom.chatRoomId!,
                        true,
                      ); // Start typing

                      // Reset Timer
                      _typingTimer?.cancel();
                      _typingTimer = Timer(Duration(seconds: 2), () {
                        typingController.updateTypingStatus(
                          chatRoom.chatRoomId!,
                          false,
                        ); // Stop typing after delay
                      });
                    },
                  ),
                ),
                // Attachment Icon
                InkWell(
                  onTap: () => _showAttachmentOptions(context),
                  child: SvgPicture.asset('assets/icons/attachment_icon.svg'),
                ),
                if (controller.isSendingMessage.value)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                    child: SizedBox(
                      width: width * 0.045,
                      height: width * 0.045,
                      child: CircularProgressIndicator(
                        color: Colors.black.withOpacity(0.7),
                        strokeWidth: 3,
                      ),
                    ),
                  )
                else
                  // Send Icon
                  IconButton(
                    onPressed: () => controller.sendMessage(context),
                    icon: SvgPicture.asset('assets/icons/send_icon.svg'),
                  ),
              ]
            ],
          ),
        ),
      );
    });
  }

  void _showAttachmentOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAttachmentOption(
                context,
                Icons.camera_alt,
                'Camera',
                Colors.green[400]!,
                () => _pickImage(ImageSource.camera),
              ),
              _buildAttachmentOption(
                context,
                Icons.insert_drive_file,
                'Document',
                Colors.red,
                () => _pickPdf(),
              ),
              _buildAttachmentOption(
                context,
                Icons.photo,
                'Gallery',
                Colors.blue,
                () => _pickImage(ImageSource.gallery),
              ),
              // _buildAttachmentOption(context, Icons.audiotrack, 'Audio', Colors.orange, chatRoomId),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? image =
        await AttachmentServices().pickImage(source: ImageSource.camera);
    if (image != null) {
      File file = File(image.path);
      Get.to(() => FullScreenImageViewLocalImage(file: file));
    }
  }

  Future _pickPdf() async {
    final controller = Get.put(ChatDocumentController());
    controller.uploadDocument();
  }

  Widget _buildAttachmentOption(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        onTap();
        Navigator.pop(context);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

// class ChatBottomBar extends StatelessWidget {
//   const ChatBottomBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     final controller = ChatDetailController.instance;

//     return Obx(
//       () => Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04,
//           vertical: height * 0.01,
//         ),
//         decoration: BoxDecoration(
//           color: const Color(0xFFF7F9FC),
//           border: Border(
//             top: BorderSide(color: Colors.grey.shade300),
//           ),
//         ),
//         child: Row(
//           children: [
//             // Message TextField
//             Expanded(
//               child: TextField(
//                 controller: controller.messageController,
//                 decoration: InputDecoration(
//                   hintText: "Message...",
//                   hintStyle: GoogleFonts.poppins(color: Colors.grey),
//                   border: InputBorder.none,
//                 ),
//                 onSubmitted: (value) => controller.sendMessage(context),
//               ),
//             ),
//             // Attachment Icon
//             InkWell(
//               onTap: () => _showAttachmentOptions(context),
//               child: SvgPicture.asset('assets/icons/attachment_icon.svg'),
//             ),
//             if (controller.isSendingMessage.value)
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//                 child: SizedBox(
//                   width: width * 0.045,
//                   height: width * 0.045,
//                   child: CircularProgressIndicator(
//                     color: Colors.black.withOpacity(0.7),
//                     strokeWidth: 3,
//                   ),
//                 ),
//               )
//             else
//               // Send Icon
//               IconButton(
//                 onPressed: () => controller.sendMessage(context),
//                 icon: SvgPicture.asset('assets/icons/send_icon.svg'),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showAttachmentOptions(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(20),
//         ),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _buildAttachmentOption(
//                 context,
//                 Icons.camera_alt,
//                 'Camera',
//                 Colors.green[400]!,
//                 () => _pickImage(ImageSource.camera),
//               ),
//               _buildAttachmentOption(
//                 context,
//                 Icons.insert_drive_file,
//                 'Document',
//                 Colors.red,
//                 () => _pickPdf(),
//               ),
//               _buildAttachmentOption(
//                 context,
//                 Icons.photo,
//                 'Gallery',
//                 Colors.blue,
//                 () => _pickImage(ImageSource.gallery),
//               ),
//               // _buildAttachmentOption(context, Icons.audiotrack, 'Audio', Colors.orange, chatRoomId),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<void> _pickImage(ImageSource source) async {
//     final XFile? image =
//         await AttachmentServices().pickImage(source: ImageSource.camera);
//     if (image != null) {
//       File file = File(image.path);
//       Get.to(() => FullScreenImageViewLocalImage(file: file));
//     }
//   }

//   Future _pickPdf() async {
//     final controller = Get.put(ChatDocumentController());
//     controller.uploadDocument();
//   }

//   Widget _buildAttachmentOption(
//     BuildContext context,
//     IconData icon,
//     String label,
//     Color color,
//     VoidCallback onTap,
//   ) {
//     return GestureDetector(
//       onTap: () {
//         onTap();
//         Navigator.pop(context);
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundColor: color,
//             child: Icon(icon, color: Colors.white, size: 30),
//           ),
//           const SizedBox(height: 8),
//           Text(label, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }
// }
