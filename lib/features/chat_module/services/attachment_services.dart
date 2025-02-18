import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class AttachmentServices {
  final _picker = ImagePicker();

  Future<List<XFile>> pickImages() async {
    final pickedFiles = await _picker.pickMultiImage();
    if (pickedFiles.isNotEmpty) {
      return pickedFiles;
    } else {
      return [];
    }
  }

  Future<XFile?> pickImage({
    required ImageSource source,
  }) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      return pickedFile;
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
    }
    return null;
  }
}
