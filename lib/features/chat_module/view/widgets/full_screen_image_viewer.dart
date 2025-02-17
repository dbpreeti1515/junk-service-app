import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../auth/view/widgets/auth_button.dart';
import '../../controllers/chat_image_controller.dart';
import '../../helper/chat_text.dart';

class FullScreenImageViewLocalImage extends StatelessWidget {
  final File file;

  const FullScreenImageViewLocalImage({
    super.key,
    required this.file,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final controller = ChatImageController.instance;
    return Scaffold(
      appBar: AppBar(
        title: ChatText(
          text: 'Image Preview',
          fontSize: width * 0.05,
          color: Colors.black,
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.close),
        ),
      ),
      body: Container(
        // color: Colors.red,
        margin: EdgeInsets.symmetric(
            vertical: height * 0.02, horizontal: width * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.05),
              child: Image.file(
                file,
                height: height * 0.7,
                width: width,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error);
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: height * 0.02,
                horizontal: width * 0.02,
              ),
              child: AuthButton(
                onPressed: () => controller.uploadImageFile(file),
                text: "Send",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
