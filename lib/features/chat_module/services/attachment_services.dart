import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class AttachmentServices {
  final _picker = ImagePicker();

  Future<List<XFile>> pickImages() async {
    final pickedFiles = await _picker.pickMultiImage();
    if (pickedFiles.isNotEmpty) {
      return pickedFiles;
    } else {
      print("No images picked");
      return [];
    }
  }

  Future<XFile?> pickImage({
    required ImageSource source,
  }) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      return pickedFile;
    } else {
      print("No image picked");
    }
    return null;
  }

  Future<File?> pickPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    File file = File(result!.files.first.path!);
    if (file.existsSync()) {
      return file;
    } else {
      print("No pdf picked");
    }
    return null;
  }

  // Future<void> openFile(String url) async {
  //   try {
  //     // Get the local directory to store the file
  //     final dir = await getApplicationDocumentsDirectory();

  //     // Extract the file name from the URL (strip query parameters if any)
  //     final fileName = url.split('/').last.split('?').first;
  //     final file = File('${dir.path}/$fileName');

  //     // Check if the file already exists locally
  //     if (file.existsSync()) {
  //       print('File exists locally, opening it...');
  //       await OpenFilex.open(file.path); // Open the local file
  //     } else {
  //       // If the file doesn't exist, download it
  //       print('Downloading file...');
  //       final response = await HttpClient().getUrl(Uri.parse(url));
  //       final downloadData = await response.close();
  //       final bytes = await consolidateHttpClientResponseBytes(downloadData);
  //       await file.writeAsBytes(bytes); // Save the file locally

  //       print('File downloaded, opening it...');
  //       await OpenFilex.open(file.path); // Open the downloaded file
  //     }
  //   } catch (e) {
  //     print('Error opening file: $e');
  //   }
  // }
}
