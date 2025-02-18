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
    required this.time,
    required this.isSent,
    required this.statusIcon,
    required this.iconColor,
    required this.messageModel,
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

// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:io';
// import 'dart:ui' as ui;
// import 'dart:math' as math;
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';
// import 'package:junk_removal_provider/features/chat_module/helper/chat_text.dart';
// import 'package:open_file/open_file.dart';

// import 'directory_path.dart';

// import 'package:path_provider/path_provider.dart';

// class DownloadFileBubble extends StatefulWidget {
//   final String fileUrl;
//   final String time;
//   final bool isSent;
//   final IconData statusIcon;
//   final Color iconColor;
//   final String localPath;

//   const DownloadFileBubble({
//     super.key,
//     required this.fileUrl,
//     required this.time,
//     required this.isSent,
//     required this.statusIcon,
//     required this.iconColor,
//     required this.localPath,
//   });

//   @override
//   State<DownloadFileBubble> createState() => _DownloadFileBubbleState();
// }

// class _DownloadFileBubbleState extends State<DownloadFileBubble> {
//   bool isDownloading = false;
//   bool fileExists = false;
//   double progress = 0;
//   late String filePath;
//   late String fileName;
//   String fileSize = "Fetching...";
//   CancelToken cancelToken = CancelToken();

//   @override
//   void initState() {
//     super.initState();
//     fileName = widget.fileUrl.split('/').last;
//     checkFileExists();
//     getFileSize();
//   }

//   Future<void> checkFileExists() async {
//     var dir = await getApplicationDocumentsDirectory();
//     filePath = '${dir.path}/$fileName';

//     print("Checking file at: $filePath");

//     bool exists = await File(filePath).exists();

//     if (!exists && widget.localPath.isNotEmpty) {
//       print("Checking localPath: ${widget.localPath}");

//       bool localExists = await File(widget.localPath).exists();
//       print("Local Path Exists: $localExists");
//       if (localExists) {
//         filePath = widget.localPath; // Use the correct local path
//         exists = true;
//       } else if (widget.localPath.contains("token=")) {
//         print("Detected remote URL, downloading file...");
//       }
//     }

//     print("Final File Path: $filePath, Exists: $exists");

//     setState(() {
//       fileExists = exists;
//     });
//   }

//   // Fetch file size using HTTP HEAD request
//   Future<void> getFileSize() async {
//     try {
//       Response response = await Dio().head(widget.fileUrl);
//       int? contentLength = response.headers.value('content-length') != null
//           ? int.tryParse(response.headers.value('content-length')!)
//           : null;

//       if (contentLength != null) {
//         setState(() {
//           fileSize = formatBytes(contentLength);
//         });
//       } else {
//         setState(() {
//           fileSize = "Unknown size";
//         });
//       }
//     } catch (e) {
//       setState(() {
//         fileSize = "Unknown size";
//       });
//     }
//   }

//   // Convert bytes to readable format
//   String formatBytes(int bytes, [int decimals = 2]) {
//     if (bytes <= 0) return "0 B";
//     const List<String> suffixes = ["B", "KB", "MB", "GB", "TB"];
//     int i = (bytes != 0) ? (math.log(bytes) ~/ 10) : 0;

//     return "${(bytes / (1 << (10 * i))).toStringAsFixed(decimals)} ${suffixes[i]}";
//   }

//   // Start file download
//   Future<void> startDownload() async {
//     cancelToken = CancelToken();
//     setState(() {
//       isDownloading = true;
//       progress = 0;
//     });

//     try {
//       await Dio().download(
//         widget.fileUrl,
//         filePath,
//         onReceiveProgress: (count, total) {
//           setState(() {
//             progress = count / total;
//           });
//         },
//         cancelToken: cancelToken,
//       );
//       setState(() {
//         isDownloading = false;
//         fileExists = true;
//       });
//     } catch (e) {
//       print(e);
//       setState(() {
//         isDownloading = false;
//       });
//     }
//   }

//   // Open downloaded file
//   void openFile() {
//     checkFileExists();
//     // print("----------Open File --------- $filePath");
//     // print(widget.localPath);
//     // print(filePath);
//     try {
//       OpenFile.open(filePath);
//     } catch (error, stackTrace) {
//       ChatHelper.onErrorHandler(error, stackTrace);
//     }
//   }

//   // Cancel downloading
//   void cancelDownload() {
//     cancelToken.cancel();
//     setState(() {
//       isDownloading = false;
//     });
//   }

//   String getFileNameFromUrl(String url) {
//     Uri uri = Uri.parse(url);
//     String path = uri.pathSegments.last; // Get last segment of the path
//     String decodedFileName = Uri.decodeComponent(
//         path.split('/').last); // Decode URL encoded file name
//     return decodedFileName.split('?').first; // Remove query parameters
//   }

//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;

//     return Align(
//       alignment: widget.isSent ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04,
//           vertical: height * 0.012,
//         ),
//         constraints: BoxConstraints(
//           maxWidth: width * 0.75,
//           minWidth: width * 0.15,
//         ),
//         decoration: BoxDecoration(
//           color:
//               widget.isSent ? const Color(0xFFD1F5F6) : const Color(0xFFF7F9FC),
//           borderRadius: BorderRadius.only(
//             topLeft: const Radius.circular(12),
//             topRight: const Radius.circular(12),
//             bottomLeft: Radius.circular(widget.isSent ? 12 : 0),
//             bottomRight: Radius.circular(widget.isSent ? 0 : 12),
//           ),
//         ),
//         child: InkWell(
//           onTap: () {
//             openFile();
//           },
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Row(
//                 children: [
//                   Icon(
//                     Icons.insert_drive_file,
//                     size: width * 0.07,
//                     color: Colors.blue,
//                   ),
//                   SizedBox(width: width * 0.02),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ChatText(
//                           text: getFileNameFromUrl(fileName),
//                           maxLines: 2,
//                           fontSize: width * 0.032,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black,
//                         ),
//                         SizedBox(height: 2),
//                         ChatText(
//                           text: fileSize,
//                           fontSize: width * 0.025,
//                           color: Colors.grey,
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: width * 0.02),
//                   isDownloading
//                       ? Padding(
//                           padding: const EdgeInsets.all(7.0),
//                           child: Stack(
//                             alignment: Alignment.center,
//                             children: [
//                               SizedBox(
//                                 width: width * 0.07,
//                                 height: width * 0.07,
//                                 child: CircularProgressIndicator(
//                                   value: progress,
//                                   backgroundColor: Colors.grey[400],
//                                   color: Colors.green,
//                                   strokeWidth: 3,
//                                   valueColor:
//                                       const AlwaysStoppedAnimation<Color>(
//                                     Colors.green,
//                                   ),
//                                 ),
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   if (
//                                       //fileExists &&
//                                       isDownloading) {
//                                     cancelDownload();
//                                   }
//                                 },
//                                 child: Icon(
//                                   Icons.close_sharp,
//                                   size: width * 0.05,
//                                   color: Colors.red,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )
//                       : IconButton(
//                           icon: Icon(
//                             fileExists ? Icons.open_in_new : Icons.download,
//                             color: fileExists ? Colors.green : Colors.grey,
//                             size: width * 0.06,
//                           ),
//                           onPressed: fileExists ? openFile : startDownload,
//                         ),
//                 ],
//               ),
//               SizedBox(height: height * 0.003),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   ChatText(
//                     text: widget.time,
//                     fontSize: width * 0.025,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey,
//                   ),
//                   if (widget.isSent) ...[
//                     SizedBox(width: width * 0.012),
//                     Icon(
//                       widget.statusIcon,
//                       color: widget.iconColor,
//                       size: width * 0.04,
//                     ),
//                   ]
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class DownloadFile extends StatefulWidget {
//   final String fileNmae;
//   const DownloadFile({
//     super.key,
//     required this.fileNmae,
//   });

//   @override
//   State<DownloadFile> createState() => _DownloadFileState();
// }

// class _DownloadFileState extends State<DownloadFile> {
//   bool isDisposed = false;
//   bool isPermission = false;
//   //final checkAllPermissions = CheckPermission();
//   bool dowloading = false;
//   bool fileExists = false;
//   double progress = 0;
//   String fileName = "";
//   late String filePath;
//   late CancelToken cancelToken;
//   var getPathFile = DirectoryPath();

//   @override
//   void dispose() {
//     isDisposed = true;
//     // Cancel any active timers or animations here
//     super.dispose();
//   }

//   @override
//   void initState() {
//     super.initState();
//     setState(() {
//       fileName = widget.fileNmae.split("/").last;
//     });
//     checkFileExit();
//   }

//   // checking for permission
//   checkPermission() async {
//     var permission = true;
//     // var permission = await checkAllPermissions.isStoragePermission();
//     if (permission) {
//       setState(() {
//         isPermission = true;
//       });
//     }
//   }

// // check if file is exits work according to it
//   checkFileExit() async {
//     var storePath = await getPathFile.getPath();
//     filePath = '$storePath/$fileName';
//     bool fileExistCheck = await File(filePath).exists();
//     if (!isDisposed) {
//       setState(() {
//         fileExists = fileExistCheck;
//       });
//     }
//   }

// // start dowloading using dio and setting the states
//   startDownload() async {
//     cancelToken = CancelToken();
//     var storePath = await getPathFile.getPath();
//     filePath = '$storePath/$fileName';
//     setState(() {
//       dowloading = true;
//       progress = 0;
//     });

//     try {
//       await Dio().download(
//         widget.fileNmae,
//         filePath,
//         onReceiveProgress: (count, total) {
//           setState(() {
//             progress = (count / total);
//           });
//         },
//         cancelToken: cancelToken,
//       );
//       setState(() {
//         dowloading = false;
//         fileExists = true;
//       });
//     } catch (e) {
//       print(e);
//       setState(() {
//         dowloading = false;
//       });
//     }
//   }

// // cancel dowloading
//   cancelDownload() {
//     cancelToken.cancel();
//     setState(() {
//       dowloading = false;
//     });
//   }

// // open file
//   openfile() {
//     OpenFile.open(filePath);
//     print("File oped $filePath");
//   }

//   @override
//   Widget build(BuildContext context) {
//     final w = MediaQuery.of(context).size.width;
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;

//     final isSent = true;

//     String getFileNameFromUrl(String url) {
//       Uri uri = Uri.parse(url);
//       String path = uri.pathSegments.last; // Get last segment of the path
//       String decodedFileName = Uri.decodeComponent(
//           path.split('/').last); // Decode URL encoded file name
//       return decodedFileName.split('?').first; // Remove query parameters
//     }

//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: width * 0.04,
//         vertical: height * 0.012,
//       ),
//       margin: EdgeInsets.only(
//         left: isSent ? width * 0.2 : 0,
//         right: isSent ? 0 : width * 0.2,
//       ),
//       constraints: BoxConstraints(
//         maxWidth: width * 0.75,
//         minWidth: width * 0.15,
//       ),
//       decoration: BoxDecoration(
//         color: isSent ? const Color(0xFFD1F5F6) : const Color(0xFFF7F9FC),
//         borderRadius: BorderRadius.only(
//           topLeft: const Radius.circular(12),
//           topRight: const Radius.circular(12),
//           bottomLeft: Radius.circular(isSent ? 12 : 0),
//           bottomRight: Radius.circular(isSent ? 0 : 12),
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         //   crossAxisAlignment: CrossAxisAlignment.end,
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           // pdf icon
//           Icon(
//             Icons.picture_as_pdf,
//             size: w / 20,
//             color: Colors.red.shade600,
//           ),
//           SizedBox(width: width * 0.02),
//           // showing the file name
//           ConstrainedBox(
//             constraints: BoxConstraints(
//               maxWidth: width * 0.4,
//               minWidth: width * 0.15,
//             ),
//             child: ChatText(
//               text:
//                   " getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae) getFileNameFromUrl(widget.fileNmae)",
//               fontSize: width * 0.032,
//               fontWeight: FontWeight.w500,
//               color: Colors.black,
//               height: 1.4,
//               maxLines: 1,
//             ),
//           ),
//           SizedBox(width: width * 0.02),
//           GestureDetector(
//             onTap: () {
//               // checking the permissions
//               if (isPermission) {
//                 fileExists && dowloading == false
//                     ? openfile()
//                     : startDownload();
//               } else {
//                 checkPermission();
//               }
//             },
//             child: fileExists
//                 // open file icon
//                 ? CircleAvatar(
//                     radius: width * 0.05,
//                     backgroundColor: Colors.green.shade200,
//                     child: Icon(
//                       Icons.save,
//                       size: w / 17,
//                       color: Colors.green.shade700,
//                     ),
//                   )
//                 : dowloading
//                     ? Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           // progess of downloading
//                           CircularProgressIndicator(
//                             value: progress,
//                             backgroundColor: Colors.grey,
//                             color: Colors.blue,
//                             valueColor: const AlwaysStoppedAnimation<Color>(
//                                 Colors.blue),
//                           ),
//                           // cancel button
//                           InkWell(
//                             onTap: () {
//                               if (fileExists && dowloading) cancelDownload();
//                             },
//                             child: Icon(
//                               Icons.close_sharp,
//                               size: w / 17,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       )
//                     // download button
//                     : CircleAvatar(
//                         radius: w / 20,
//                         backgroundColor: Colors.blue.shade100,
//                         child: Icon(
//                           Icons.download,
//                           size: w / 17,
//                         ),
//                       ),
//           ),
//         ],
//       ),
//     );
//   }
// }
