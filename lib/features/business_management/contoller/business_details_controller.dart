import 'dart:io'; 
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
  var companyNameError = ''.obs;
  var companyAboutError = ''.obs;
  var companyAddressError = ''.obs;
  var eircodeError = ''.obs;
  var phoneError = ''.obs;
  var emailError = ''.obs;

  var selectedService = "".obs;

  // /// LAT & LONG
  // var latitude = ''.obs;
  // var longitude = ''.obs;

  // Form validation key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Rx<String> address = "".obs;

  var logoFile = Rxn<File>();
  var isButtonEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    fieldListener();
  }

    // setting services
  void setService(String value) {
    if (selectedService.value != value) {
      selectedService.value = value;
      checkFormValidation();
    }
  }

  // it is listing to all the fields
  void fieldListener() {
    // Listen to text fields
    for (var controller in [
      companyNameController,
      descriptionController,
      descriptionController,
      addressController,
      eircodeController,
      phoneNumberController,
      emailController,
    ]) {
      controller.addListener(checkFormValidation);
    }

    // Listen to Rx address string changes
    // ever(address, (_) => checkFormValidation());
  }

  // Check if all required fields are filled
  void checkFormValidation() {
    bool isAnyDayOpen =
        businessHours.values.any((day) => day['open'] == true) ? true : false;

    isButtonEnabled.value = validateName(companyNameController.text) &&
        logoFile.value != null &&
        validateAbout(descriptionController.text) &&
        validateAddress2(addressController.value.text) &&
        validateEir(eircodeController.text) &&
        validatePhone(phoneNumberController.text) &&
        validateEmail(emailController.text) &&
        selectedService.value.isNotEmpty &&
        isAnyDayOpen;
  }

  var businessHours = <String, Map<String, dynamic>>{
    'monday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'tuesday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'wednesday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'thursday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'friday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'saturday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
    'sunday': {
      'open': false,
      'openingTime': '9:00 AM',
      'closingTime': '5:00 PM'
    },
  }.obs;

  var isLoading = false.obs;

  // Method to update location

  // Toggle the open/closed status for a specific day
  void toggleBusinessDay(String day, bool isOpen) {
    businessHours[day]!['open'] = isOpen;
    businessHours.refresh();
    checkFormValidation();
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

      // Getting Coordinates from address
      // final location = await Utils.getAddressCordinates(address.value.trim());
      // final placemarks = await placemarkFromCoordinates(location.latitude, location.longitude);
      // final place = placemarks.first;
      //
      // latitude.value = location.latitude.toString();
      // longitude.value = location.longitude.toString();

      Map<String, dynamic> businessInfo = {
        'companyName': companyNameController.text.trim(),
        'companyDescription': descriptionController.text.trim(),
        'companyAddress': addressController.text.trim(),
        'eirCode': eircodeController.text.trim(),
        // 'radius': double.parse(radiusController.text.trim()),
        'phoneNumber': phoneNumberController.text.trim(),
        'businessEmail': emailController.text.trim(),
        'businessHours': businessHours,
        'companyLogo': logoUrl,
      };

      // Map<String, dynamic> coordinates = {
      //   'latitude': location.latitude,
      //   'longitude' : location.longitude,
      //   'city' : place.locality ?? '',
      // };

      await _providerRepository.saveBusinessInfo(
        uid: uid,
        businessInfo: businessInfo,
        // coordinates: coordinates,
        serviceType: selectedService.value
      );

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
    final picker = ImagePicker();
    try {
      final XFile? pickedFile =
          await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        logoFile.value = File(pickedFile.path);
        checkFormValidation();
      }
    } catch (e) {
      // print("Error picking image: $e");
      MySnackBar.showError(title: 'Error picking Image');
    }
  }

  // Function to clear the selected logo
  void clearLogo() {
    logoFile.value = null;
    checkFormValidation();
  }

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

    // print("-----fullname--- ${companyNameController.text}");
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

    // print("-----fullname--- ${descriptionController.text}");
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
    // address.value = name;

    // print("-----fullname--- ${addressController.text}");
    // validateAddress(address.value.trim());
    validateAddress2(addressController.text);
  }

  bool validateAddress2(String companyName) {
    if (companyName.trim().isEmpty) {
      companyAddressError.value = 'Enter some data';
      return false;
    } else if (companyName.trim().length < 5) {
      companyAddressError.value = 'Data must be at least 3 characters long';
      return false;
    }
    companyAddressError.value = '';
    return true;
  }

  // bool validateAddress(String companyName) {
  //   if (companyName.trim().isEmpty) {
  //     companyAddressError.value = 'Enter some data';
  //     return false;
  //   } else if (companyName.trim().length < 3) {
  //     companyAddressError.value = 'Data must be at least 3 characters long';
  //     return false;
  //   }
  //   companyAddressError.value = '';
  //   return true;
  // }

  void updateEir(String name) {
    eircodeController.text = name;
    // print("-----fullname--- ${eircodeController.text}");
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

    // print("-----fullname--- ${phoneNumberController.text}");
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

    // print("-----fullname--- ${emailController.text}");
    validateEmail(emailController.text);
  }

  bool validateEmail(String companyName) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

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

  // void updateRadius(String name) {
  //   radiusController.text = name;
  //
  //   // print("-----fullname--- ${emailController.text}");
  //   validateRadius(radiusController.text);
  // }

  // bool validateRadius(String radius) {
  //   if (radius.trim().isEmpty) {
  //     radiusError.value = 'Enter service radius';
  //     return false;
  //   }
  //   radiusError.value = '';
  //   return true;
  // }

  /// For Address Pick Up

  // final addressPickUpController = Get.put(AddressPickupController());
  //
  // void setAddress(BuildContext context) {
  //   final error = validateAddress(addressPickUpController.selectedAddress);
  //
  //   if (!error) {
  //     return;
  //   }
  //
  //   if (addressPickUpController.selectedAddress.trim().isNotEmpty) {
  //     address.value = addressPickUpController.selectedAddress.trim();
  //     address.refresh();
  //     addressPickUpController.clearSelectedAddress();
  //     ("Selected Address = ${address.value}").log("Form Address");
  //   } else {
  //     addressPickUpController.clearSelectedAddress();
  //     MySnackBar.showWarning(
  //         title: 'Oh snap!',
  //         message: "Can't apply some route options. Try again");
  //   }
  // }
}



