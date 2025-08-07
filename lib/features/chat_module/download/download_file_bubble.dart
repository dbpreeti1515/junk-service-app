// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;
import 'package:junk_removal_provider/features/chat_module/download/download_file_controller.dart';
import 'package:junk_removal_provider/features/chat_module/models/chat_room_model.dart';

class DownloadFileBubble extends StatelessWidget {
  final MessageModel messageModel;
  final String time;
  final bool isSent;
  final IconData statusIcon;
  final Color iconColor;

  const DownloadFileBubble({
    super.key,
    required this.messageModel,
    required this.time,
    required this.isSent,
    required this.statusIcon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      DownloadFileController(),
      tag: messageModel.attachmentUrl,
    );

    controller.initialize(
      messageModel.attachmentUrl ?? "",
      messageModel.localUrl ?? "",
    );

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    //print("Message: $message");

    return Align(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.012,
        ),
        constraints: BoxConstraints(
          maxWidth: width * 0.75,
          minWidth: width * 0.15,
        ),
        decoration: BoxDecoration(
          color: isSent ? const Color(0xFFD1F5F6) : const Color(0xFFF7F9FC),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(isSent ? 12 : 0),
            bottomRight: Radius.circular(isSent ? 0 : 12),
          ),
        ),
        child: InkWell(
          onTap: () => controller.openFile(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(Icons.insert_drive_file,
                      size: width * 0.07, color: Colors.blue),
                  SizedBox(width: width * 0.02),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          messageModel.message,
                          //  controller.getFileNmae(),
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 2),
                        Obx(() => Text(
                              controller.fileSize.value,
                              style: TextStyle(
                                fontSize: width * 0.025,
                                color: Colors.grey,
                              ),
                            )),
                      ],
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Obx(
                    () => controller.isDownloading.value
                        ? Padding(
                            padding: const EdgeInsets.all(7.0),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: width * 0.07,
                                  height: width * 0.07,
                                  child: CircularProgressIndicator(
                                    value: controller.progress.value,
                                    backgroundColor: Colors.grey[400],
                                    color: Colors.green,
                                    strokeWidth: 3,
                                  ),
                                ),
                                InkWell(
                                  onTap: controller.cancelDownload,
                                  child: Icon(
                                    Icons.close_sharp,
                                    size: width * 0.05,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : IconButton(
                            icon: Icon(
                              controller.fileExists.value
                                  ? Icons.open_in_new
                                  : Icons.download,
                              color: controller.fileExists.value
                                  ? Colors.green
                                  : Colors.grey,
                              size: width * 0.06,
                            ),
                            onPressed: controller.fileExists.value
                                ? controller.openFile
                                : controller.startDownload,
                          ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.003),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(time,
                      style: TextStyle(
                          fontSize: width * 0.025,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey)),
                  if (isSent) ...[
                    SizedBox(width: width * 0.012),
                    Icon(statusIcon, color: iconColor, size: width * 0.04),
                  ]
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
