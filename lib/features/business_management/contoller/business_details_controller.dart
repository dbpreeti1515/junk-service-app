import 'dart:io';

// import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/helper/check_permission.dart';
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
  var companyNameError = ''.obs;
  var companyAboutError = ''.obs;
  var companyAddressError = ''.obs;
  var eircodeError = ''.obs;
  var phoneError = ''.obs;
  var emailError = ''.obs;
  // Form validation key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var logoFile = Rxn<File>();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;
  var isButtonEnabled = false.obs; // for button logic

  @override
  void onInit() {
    super.onInit();
    fieldListener();
  }

  // it is listing to all the fields
  void fieldListener() {
    for (var controller in [
      companyNameController,
      descriptionController,
      addressController,
      eircodeController,
      phoneNumberController,
      emailController
    ]) {
      controller.addListener(checkFormValidation);
    }
  }

  // Check if all required fields are filled

  void checkFormValidation() {
    // Email validation regex pattern
    // final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.com');
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    isButtonEnabled.value = companyNameController.text.isNotEmpty &&
        logoFile.value != null &&
        descriptionController.text.isNotEmpty &&
        addressController.text.isNotEmpty &&
        eircodeController.text.isNotEmpty &&
        phoneNumberController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        emailRegex.hasMatch(emailController.text); // Email validation;
  }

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
    // if (!isOpen) {
    //   businessHours[day]!['openingTime'] = '';
    //   businessHours[day]!['closingTime'] = '';
    // }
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

      String? logoUrl = await _uploadLogoToStorage();

      print('----logoUrl----: $logoUrl');

      Map<String, dynamic> businessInfo = {
        'companyName': companyNameController.text.trim(),
        'companyDescription': descriptionController.text.trim(),
        'companyAddress': addressController.text.trim(),
        'eirCode': eircodeController.text.trim(),
        'phoneNumber': phoneNumberController.text.trim(),
        'businessEmail': emailController.text.trim(),
        'businessHours': businessHours,
        'companyLogo': logoUrl,
      };

      await _providerRepository.saveBusinessInfo(
          uid: uid, businessInfo: businessInfo);

      // Show success snack-bar
      MySnackBar.showSuccess(
          title: 'Success', message: 'Business details saved successfully!');

      // Redirect to the "My Services" screen
      Get.toNamed(AppRouter.myServices);
    } catch (e) {
      MySnackBar.showError(title: 'Error saving business details: $e');

      print("Error saving business details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Function to pick image
  Future<void> pickLogoImage() async {
    // bool hasPermission = await PermissionManager.checkStoragePermission();
    final picker = ImagePicker();
    // if (!hasPermission) {
    //   MySnackBar.showError(title: 'Error', message: "Permission denied");
    //   return;
    // }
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

  // Function to clear the selected logo
  void clearLogo() {
    logoFile.value = null;
  }

  Future<void> saveDocTemp() async {
    isLoading.value = true;
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      String? businessIdUrl = await uploadFile('businessId');
      String? insuranceIdUrl = await uploadFile('insuranceId');
      String? wasteCollectionPermitUrl =
          await uploadFile('wasteCollectionPermit');

      print('-------------businessIdUrl: $businessIdUrl');
      print('-------------insuranceIdUrl: $insuranceIdUrl');
      print('-------------wasteCollectionPermitUrl: $wasteCollectionPermitUrl');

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

      MySnackBar.showSuccess(title: 'Business Document saved successfully!');
      Get.offNamed(AppRouter.navigation);
    } catch (e) {
      MySnackBar.showError(title: 'Error saving business details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> uploadFile(String docType) async {
    User? user = FirebaseAuth.instance.currentUser;
    File? file = logoFile.value;
    print("111111111 File - $file");
    if (file == null) return null;
    try {
      String fileName = 'providers/${user?.uid}/businessDoc/document';
      print('22222 File Name - $fileName');
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
      print('33333 Storage Ref - $storageRef');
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

  Future<String?> _uploadLogoToStorage() async {
    User? user = FirebaseAuth.instance.currentUser!;
    if (logoFile.value == null) return null;

    print("logoFile.value----------: ${logoFile.value}");
    try {
      String fileName = 'providers/${user.uid}/profileImage/image';
      print("file name ------ $fileName");
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);

      print("------- storageRef ---- $storageRef");
      await storageRef.putFile(logoFile.value!);

      // Get download URL
      String downloadUrl = await storageRef.getDownloadURL();

      print('downloadUrl------------: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      MySnackBar.showError(title: 'Error uploading logo: $e');
      return null;
    }
  }

  // Methods to update fields
  void updateFullName(String name) {
    companyNameController.text = name;

    print("-----fullname--- ${companyNameController.text}");
    validateName(companyNameController.text);
  }

  bool validateName(String companyName) {
    if (companyName.trim().isEmpty) {
      companyNameError.value = 'Enter some data';
      return false;
    } else if (companyName.trim().length < 5) {
      companyNameError.value = 'Data must be at least 5 characters long';
      return false;
    }
    companyNameError.value = '';
    return true;
  }

  void updateAbout(String name) {
    descriptionController.text = name;

    print("-----fullname--- ${descriptionController.text}");
    validateAbout(descriptionController.text);
  }

  bool validateAbout(String companyName) {
    if (companyName.trim().isEmpty) {
      companyAboutError.value = 'Enter some data';
      return false;
    } else if (companyName.trim().length < 5) {
      companyAboutError.value = 'Data must be at least 5 characters long';
      return false;
    }
    companyAboutError.value = '';
    return true;
  }

  void updateAddress(String name) {
    addressController.text = name;

    print("-----fullname--- ${addressController.text}");
    validateAddress(addressController.text);
  }

  bool validateAddress(String companyName) {
    if (companyName.trim().isEmpty) {
      companyAddressError.value = 'Enter some data';
      return false;
    } else if (companyName.trim().length < 5) {
      companyAddressError.value = 'Data must be at least 5 characters long';
      return false;
    }
    companyAddressError.value = '';
    return true;
  }

  void updateEir(String name) {
    eircodeController.text = name;

    print("-----fullname--- ${eircodeController.text}");
    validateEir(eircodeController.text);
  }

  bool validateEir(String companyName) {
    if (companyName.trim().isEmpty) {
      eircodeError.value = 'Enter some data';
      return false;
    } else if (companyName.trim().length < 5) {
      eircodeError.value = 'Data must be at least 5 characters long';
      return false;
    }
    eircodeError.value = '';
    return true;
  }

  void updatePhone(String name) {
    phoneNumberController.text = name;

    print("-----fullname--- ${phoneNumberController.text}");
    validatePhone(phoneNumberController.text);
  }

  bool validatePhone(String companyName) {
    if (companyName.trim().isEmpty) {
      phoneError.value = 'Enter some data';
      return false;
    } else if (companyName.trim().length < 8) {
      phoneError.value = 'Data must be at 7+  characters long';
      return false;
    }
    phoneError.value = '';
    return true;
  }

  void updateEmail(String name) {
    emailController.text = name;

    print("-----fullname--- ${emailController.text}");
    validateEmail(emailController.text);
  }

  bool validateEmail(String companyName) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    ; // Email validation;
    if (companyName.trim().isEmpty) {
      emailError.value = 'Enter some data';
      return false;
    } else if (!emailRegex.hasMatch(emailController.text)) {
      emailError.value = 'Invalid Email';
      return false;
    }
    emailError.value = '';
    return true;
  }
}
