import 'dart:io';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/routing/router.dart';
import '../../auth/repositories/provider_repository.dart';

class DocumentUploadController extends GetxController {
  final ProviderRepository _providerRepository = ProviderRepository();

  // Observables to manage file selections
  var businessIdFile = Rxn<File>();
  var insuranceIdFile = Rxn<File>();
  var wasteCollectionPermitFile = Rxn<File>();

  var isButtonEnabled = false.obs; // For button logic
  var isLoading = false.obs; // Loading indicator for file upload

  // Check if all required files are selected
  void checkDocFormValidation() {
    isButtonEnabled.value = businessIdFile.value != null &&
        insuranceIdFile.value != null &&
        wasteCollectionPermitFile.value != null;
  }

  Future<void> saveDocuments() async {
    isLoading.value = true;
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      String? businessIdUrl =
          await uploadFile(businessIdFile.value, 'businessId');
      String? insuranceIdUrl =
          await uploadFile(insuranceIdFile.value, 'insuranceId');
      String? wasteCollectionPermitUrl = await uploadFile(
          wasteCollectionPermitFile.value, 'wasteCollectionPermit');

      if (businessIdUrl == null ||
          insuranceIdUrl == null ||
          wasteCollectionPermitUrl == null) {
        MySnackBar.showError(
            title: 'Error uploading documents. Please try again.');
        return;
      }

      Map<String, dynamic> docs = {
        'businessId': businessIdUrl,
        'insuranceId': insuranceIdUrl,
        'wasteCollectionPermit': wasteCollectionPermitUrl,
      };

      await _providerRepository.saveBusinessDoc(uid: userId, businessDoc: docs);

      MySnackBar.showSuccess(
          title: 'Success', message: 'Business Document saved successfully!');
      Get.offAllNamed(AppRouter.navigation); // Navigate to next screen
    } catch (e) {
      MySnackBar.showError(title: 'Error saving business details');
      print('Error saving business details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> uploadFile(File? file, String docType) async {
    if (file == null) return null;
    try {
      String fileName =
          'providers/${FirebaseAuth.instance.currentUser!.uid}/businessDoc/$docType';
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
      UploadTask uploadTask = storageRef.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      MySnackBar.showError(title: 'Error uploading file: $e');
      return null;
    }
  }
}
