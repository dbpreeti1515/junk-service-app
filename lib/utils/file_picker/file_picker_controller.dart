import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';
import '../helper/check_permission.dart';

class FilePickerController extends GetxController {
  static FilePickerController get instance => Get.find();
  final ImagePicker _picker = ImagePicker();

  final Rx<XFile?> _image = Rx<XFile?>(null);
  final RxList<XFile> _images = <XFile>[].obs;
  bool _isPickingImage = false;

  List<XFile> get images => _images;
  XFile? get image => _image.value;

  // Pick a single image from specified source (Gallery or Camera)
  Future<void> pickImage({required ImageSource source}) async {
    if (_isPickingImage) return; // Prevent multiple triggers
    _isPickingImage = true;

    try {
      final XFile? pickedImage = await _picker.pickImage(source: source);
      if (pickedImage != null) {
        _image.value = pickedImage;
      }
    } finally {
      _isPickingImage = false;
      update();
    }
  }

  // Pick multiple images from gallery
  Future<void> pickImages(BuildContext context) async {
    bool hasPermission = await PermissionManager.checkStoragePermission();
    if (!hasPermission) {
      MySnackBar.showError(title: "Permission denied");
      return;
    }
    final List<XFile> pickedImages = await _picker.pickMultiImage();
    _images.addAll(pickedImages);
    update();
  }

  // Pick a document (for "My Document" option)
  Future<void> pickDocument(BuildContext context) async {
    bool hasPermission = await PermissionManager.checkStoragePermission();
    if (!hasPermission) {
      MySnackBar.showError(title: "Permission denied");
      return;
    }

    // Use file picker package or similar to pick documents
    // Here, we assume you have a method to pick documents
    final XFile? pickedDocument = await _picker.pickImage(source: ImageSource.gallery); // Replace this with actual document picker if available
    if (pickedDocument != null) {
      _image.value = pickedDocument;
    }
    update();
  }

  // Clear all picked files
  void clearAll() {
    _images.clear();
    _image.value = null;
    update();
  }
}
