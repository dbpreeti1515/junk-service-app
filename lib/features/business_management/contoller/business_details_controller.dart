import 'dart:io';

// import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/routing/router.dart';
import '../../auth/repositories/provider_repository.dart';

class BusinessDetailsController extends GetxController {
  final ProviderRepository _providerRepository = ProviderRepository();

  final companyNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final addressController = TextEditingController();
  final eircodeController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();

  var logoFile = Rxn<File>();
  var companyLogoUrl = ''.obs;


  var businessIdFile = Rxn<File>();
  var businessIdUrl = ''.obs;

  var insuranceIdFile = Rxn<File>();
  var insuranceIdUrl = ''.obs;

  var wasteCollectionPermitFile = Rxn<File>();
  var wasteCollectionPermitUrl = ''.obs;

  var businessHours = <String, Map<String, dynamic>>{
    'monday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'tuesday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'wednesday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'thursday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'friday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'saturday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'sunday': {
      'open': true,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
  }.obs;

  var isLoading = false.obs;

  // Toggle the open/closed status for a specific day
  void toggleBusinessDay(String day, bool isOpen) {
    businessHours[day]!['open'] = isOpen;
    businessHours.refresh();
  }

  // Set the opening or closing time for a specific day
  void setBusinessHours(String day, String field, String time) {
    businessHours[day]![field] = time;
    businessHours.refresh();
  }

  Future<void> pickTime(BuildContext context, String day, String field) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      String formattedTime = pickedTime.format(context);
      businessHours[day]![field] = formattedTime;
      businessHours.refresh();
    }
  }

  Future<void> saveBusinessDetails() async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      // String? logoUrl = await _uploadLogoToStorage();

      Map<String, dynamic> businessInfo = {
        'companyName': companyNameController.text.trim(),
        'companyDescription': descriptionController.text.trim(),
        'companyAddress': addressController.text.trim(),
        'eirCode': eircodeController.text.trim(),
        'phoneNumber': phoneNumberController.text.trim(),
        'businessEmail': emailController.text.trim(),
        'businessHours': businessHours,
        'companyLogo': companyLogoUrl.isNotEmpty ? companyLogoUrl : logoFile,
      };

      await _providerRepository.saveBusinessInfo(
          uid: uid, businessInfo: businessInfo);

      // Show success snack-bar
      MySnackBar.showSuccess(title: 'Business details saved successfully!');

      // Redirect to the "My Services" screen
      Get.toNamed(AppRouter.myServices);
    } catch (e) {
      MySnackBar.showError(title: 'Error saving business details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateSaveBusinessDetails() async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      // String? logoUrl = await _uploadLogoToStorage();

      if(companyLogoUrl.isNotEmpty || logoFile.value != null) {
        MySnackBar.showError(title: 'Error saving business details. Please try again.');
        return ;}
      if(businessIdUrl.isNotEmpty || businessIdFile.value != null) {
        MySnackBar.showError(title: 'Error saving business details. Please try again.');
        return ;}
      if(insuranceIdUrl.isNotEmpty || insuranceIdFile.value != null) {
        MySnackBar.showError(title: 'Error saving business details. Please try again.');
        return ;}
      if(wasteCollectionPermitUrl.isNotEmpty || wasteCollectionPermitFile.value != null) {
        MySnackBar.showError(title: 'Error saving business details. Please try again.');
        return ;}
//
      Map<String, dynamic> businessInfo = {
        'companyName': companyNameController.text.trim(),
        'companyDescription': descriptionController.text.trim(),
        'companyAddress': addressController.text.trim(),
        'eirCode': eircodeController.text.trim(),
        'phoneNumber': phoneNumberController.text.trim(),
        'businessEmail': emailController.text.trim(),
        'businessHours': businessHours,
        'companyLogo': companyLogoUrl.isNotEmpty ? companyLogoUrl : logoFile,
      };

      Map<String, dynamic> businessDoc = {
        'businessId': businessIdUrl.isNotEmpty ? businessIdUrl : businessIdFile,
        'insuranceId': insuranceIdUrl.isNotEmpty ? insuranceIdUrl : insuranceIdFile,
        'wasteCollectionPermit': wasteCollectionPermitUrl.isNotEmpty ? wasteCollectionPermitUrl : wasteCollectionPermitFile,
      };


      await _providerRepository.saveBusinessInfo(
          uid: uid, businessInfo: businessInfo);

      await _providerRepository.saveBusinessDoc(uid: uid, businessDoc: businessDoc);

      // Show success snack-bar
      MySnackBar.showSuccess(title: 'Business details saved successfully!');

      // Redirect to the "My Services" screen
      Get.toNamed(AppRouter.myServices);
    } catch (e,s) {
      MySnackBar.showError(title: 'Error saving business details: $e $s');
    } finally {
      isLoading.value = false;
    }
  }

  // Function to pick image
  Future<void> pickLogoImage() async {
    final picker = ImagePicker();

    try {
      final XFile? pickedFile =
          await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        logoFile.value = File(pickedFile.path);
      }
    } catch (e) {
      // print("Error picking image: $e");
      MySnackBar.showError(title: 'Error picking Image');
    }
  }

  // Function to pick image
  Future<void> pickImage(Rxn<File> file) async {
    final picker = ImagePicker();

    try {
      final XFile? pickedFile =
      await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        file.value = File(pickedFile.path);
        print("-------------------------  ${ businessIdFile.value} -------- ${file.value}");
        file.refresh();
        // file.value = File(pickedFile.path);
      }
    } catch (e) {
      // print("Error picking image: $e");
      MySnackBar.showError(title: 'Error picking Image');
    }
  }

  // Function to clear the selected logo
  void clearLogo() {
    logoFile.value = null;
  }

  // Function to clear the selected logo
  void clearImage(File? file) {
    file = null;
  }

  Future<void> saveDocTemp() async {
    isLoading.value = true;
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      String? businessIdUrl = await uploadFile('businessId');
      String? insuranceIdUrl = await uploadFile('insuranceId');
      String? wasteCollectionPermitUrl = await uploadFile('wasteCollectionPermit');

      if (businessIdUrl == null || insuranceIdUrl == null || wasteCollectionPermitUrl == null) {
        MySnackBar.showError(title: 'Error uploading documents. Please try again.');
        return;
      }

      Map<String, dynamic> docs = {
        'businessId': businessIdUrl,
        'insuranceId': insuranceIdUrl,
        'wasteCollectionPermit': wasteCollectionPermitUrl,
      };

      await _providerRepository.saveBusinessDoc(uid: userId, businessDoc: docs);
      MySnackBar.showSuccess(title: 'Business Document saved successfully!');
      Get.offNamed(AppRouter.navigation);
    } catch (e) {
      MySnackBar.showError(title: 'Error saving business details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> uploadFile(String docType) async {
    File? file = logoFile.value;
    if (file == null) return null;
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;
      String fileName = '$userId/$docType/${DateTime.now().millisecondsSinceEpoch}.jpg';
      Reference storageRef = FirebaseStorage.instance.ref().child('business_docs/$fileName');
      UploadTask uploadTask = storageRef.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      MySnackBar.showError(title: 'Error uploading file: $e');
      return null;
    }
  }

  // Future<void> saveDocTemp() async {
  //   isLoading.value = true;
  //   try {
  //     String userid = FirebaseAuth.instance.currentUser!.uid;
  //
  //     Map<String, dynamic> docs = {
  //       'businessId':
  //           'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8dovyZgFFrWKlUaVw0bBm3RtO7kub7QIEy0tJlcpiMFiTmRGkbBV3eMkk5do8bJkSvVE&usqp=CAU',
  //       'insuranceId':
  //           'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8dovyZgFFrWKlUaVw0bBm3RtO7kub7QIEy0tJlcpiMFiTmRGkbBV3eMkk5do8bJkSvVE&usqp=CAU',
  //       'wasteCollectionPermit':
  //           'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8dovyZgFFrWKlUaVw0bBm3RtO7kub7QIEy0tJlcpiMFiTmRGkbBV3eMkk5do8bJkSvVE&usqp=CAU',
  //     };
  //
  //     await _providerRepository.saveBusinessDoc(uid: userid, businessDoc: docs);
  //
  //     // Show success snack-bar
  //     MySnackBar.showSuccess(title: 'Business Document saved successfully!');
  //
  //     // Get.toNamed(AppRouter.home);
  //     Get.offNamed(AppRouter.navigation);
  //   } catch (e) {
  //     MySnackBar.showError(title: 'Error saving business details: $e');
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Upload logo to Firebase Storage
  // Future<String?> _uploadLogoToStorage() async {
  //   if (logoFile.value == null) return null;
  //
  //   try {
  //     String uid = FirebaseAuth.instance.currentUser!.uid;
  //     String fileName = 'logos/$uid/${DateTime.now().millisecondsSinceEpoch}.jpg';
  //     Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
  //     await storageRef.putFile(logoFile.value!);
  //
  //     // Get download URL
  //     String downloadUrl = await storageRef.getDownloadURL();
  //     return downloadUrl;
  //   } catch (e) {
  //     MySnackBar.showError(title: 'Error uploading logo: $e');
  //     return null;
  //   }
  // }
}
