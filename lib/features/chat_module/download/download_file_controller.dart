// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;
import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

class DownloadFileController extends GetxController {
  var isDownloading = false.obs;
  var fileExists = false.obs;
  RxString fileUrl = "".obs;
  RxString localPath = "".obs;
  var progress = 0.0.obs;
  var fileSize = "Fetching...".obs;
  late String filePath;
  late String fileName;
  CancelToken cancelToken = CancelToken();

  void initialize(String ffileUrl, String llocalPath) async {
    fileName = ffileUrl.split('/').last;
    fileUrl.value = ffileUrl;
    localPath.value = llocalPath;
    checkFileExists();
    getFileSize();
  }

  Future<void> checkFileExists() async {
    try {
      var dir = await getApplicationDocumentsDirectory();
      filePath = '${dir.path}/$fileName';

      bool exists = await File(filePath).exists();

      if (!exists && localPath.isNotEmpty) {
        bool localExists = await File(localPath.value).exists();

        if (localExists) {
          filePath = localPath.value;
          exists = true;
        }
      }

      // print("Final File Path: $filePath, Exists: $exists");

      fileExists.value = exists;
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }

  Future<void> getFileSize() async {
    try {
      Response response = await Dio().head(fileUrl.value);
      int? contentLength = response.headers.value('content-length') != null
          ? int.tryParse(response.headers.value('content-length')!)
          : null;

      fileSize.value =
          contentLength != null ? formatBytes(contentLength) : "Unknown size";
    } catch (error, stackTrace) {
      fileSize.value = "Unknown size";
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }

  String formatBytes(int bytes, [int decimals = 2]) {
    try {
      if (bytes <= 0) return "0 B";

      const List<String> suffixes = ["B", "KB", "MB", "GB", "TB"];
      int i = (bytes != 0) ? (math.log(bytes) / math.log(1024)).floor() : 0;

      return "${(bytes / math.pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}";
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
      return "Unknown size";
    }
  }

  String getFileNameFromUrl() {
    Uri uri = Uri.parse(fileUrl.value);
    String path = uri.pathSegments.last; // Get last segment of the path
    String decodedFileName = Uri.decodeComponent(path.split('/').last);
    // "decodedFileName: $decodedFileName".log();
    return decodedFileName.split('?').first; // Remove query parameters
  }

  Future<void> startDownload() async {
    cancelToken = CancelToken();
    isDownloading.value = true;
    progress.value = 0;

    try {
      await Dio().download(
        fileUrl.value,
        filePath,
        onReceiveProgress: (count, total) {
          progress.value = count / total;
        },
        cancelToken: cancelToken,
      );
      isDownloading.value = false;
      fileExists.value = true;
    } catch (error, stackTrace) {
      // debugPrint("Download error: $e");
      ChatHelper.onErrorHandler(error, stackTrace);
      isDownloading.value = false;
    }
  }

  void cancelDownload() {
    cancelToken.cancel();
    isDownloading.value = false;
  }

  void openFile() {
    checkFileExists();
    debugPrint("Opening file: $filePath");
    try {
      OpenFile.open(filePath);
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }
}
