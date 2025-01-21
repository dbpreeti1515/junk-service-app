import 'dart:io';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/routing/router.dart';
import '../../auth/repositories/provider_repository.dart';

class DocumentUploadController extends GetxController {
  final ProviderRepository _providerRepository = ProviderRepository();
  final ImagePicker _picker = ImagePicker();

  // File management variables
  var selectedFiles = <String, XFile?>{
    'Business ID': null,
    'Insurance Documents': null,
    'Waste Collection Permit': null,
  }.obs;

  var isLoading = false.obs;

  // Pick a single document (Image/Document)
  Future<void> pickDocument(String documentType) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        selectedFiles[documentType] = pickedFile;
        MySnackBar.showSuccess(title: '$documentType uploaded successfully!');
        update();
      }
    } catch (e) {
      MySnackBar.showError(title: 'Error picking $documentType: $e');
    }
  }

  // Clear all files
  void clearAll() {
    for (var key in selectedFiles.keys) {
      selectedFiles[key] = null;
    }
    update();
  }

  // Upload selected files to Firebase Storage
  Future<Map<String, String>> _uploadDocuments() async {
    Map<String, String> uploadedUrls = {};
    String uid = FirebaseAuth.instance.currentUser!.uid;

    for (String docName in selectedFiles.keys) {
      final XFile? file = selectedFiles[docName];
      if (file != null) {
        try {
          String filePath =
              'providers/$uid/documents/$docName-${DateTime.now().millisecondsSinceEpoch}.jpg';
          Reference storageRef = FirebaseStorage.instance.ref().child(filePath);

          await storageRef.putFile(File(file.path));
          String downloadUrl = await storageRef.getDownloadURL();
          uploadedUrls[docName] = downloadUrl;
        } catch (e) {
          throw 'Error uploading $docName: $e';
        }
      }
    }
    return uploadedUrls;
  }

  // Save document URLs to Firestore
  Future<void> saveDocuments() async {
    isLoading.value = true;

    try {
      // Validate if all required documents are uploaded
      if (selectedFiles.values.any((file) => file == null)) {
        MySnackBar.showError(title: 'Please upload all required documents.');
        return;
      }

      // Upload documents to Firebase Storage
      Map<String, String> uploadedUrls = await _uploadDocuments();
      String uid = FirebaseAuth.instance.currentUser!.uid;

      // Save URLs to Firestore
      await _providerRepository.saveBusinessDoc(uid: uid, businessDoc: uploadedUrls);

      MySnackBar.showSuccess(title: 'Documents uploaded successfully!');
      // Get.offNamed(AppRouter.home); // Navigate to Home screen
      Get.offNamed(AppRouter.navigation); // Navigate to Home screen
    } catch (e) {
      MySnackBar.showError(title: 'Error saving documents: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
