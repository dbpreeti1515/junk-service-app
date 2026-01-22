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

  // Clear the previously selected image before opening picker
  void clearFile() {
    _image.value = null;
    update();
  }

  // Pick a single image from specified source (Gallery or Camera)
  Future<void> pickImage({required ImageSource source}) async {
    if (_isPickingImage) return;
    _isPickingImage = true;

    try {
      clearFile(); // Reset previous selection before picking
      final XFile? pickedImage = await _picker.pickImage(
        source: source,
        imageQuality: 85, // Optional: reduce image quality to save space
      );
      if (pickedImage != null) {
        _image.value = pickedImage;
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
      // Re-throw to let caller handle the error
      rethrow;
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

    clearFile(); // Reset previous selection before picking
    // Use file picker package or similar to pick documents
    // Replace with actual document picker method if available
    final XFile? pickedDocument =
        await _picker.pickImage(source: ImageSource.gallery);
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
