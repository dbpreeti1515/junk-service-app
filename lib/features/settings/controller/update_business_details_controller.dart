import 'dart:io';

// import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';
import '../../../controllers/current_user_controller.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/utils.dart';
import '../../auth/controller/address_pickup_controller.dart';
import '../../auth/repositories/provider_repository.dart';

class UpdateBusinessDetailsController extends GetxController {
  final ProviderRepository _providerRepository = ProviderRepository();
  final CurrentUserController currentUserController = Get.find();

  final companyNameController = TextEditingController();
  final descriptionController = TextEditingController();
  // final addressController = TextEditingController();
  final eircodeController = TextEditingController();
  final radiusController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();

  Rx<String> address = "".obs;

  /// LAT & LONG
  var latitude = ''.obs;
  var longitude = ''.obs;

  var logoFile = Rxn<File>();
  var companyLogoUrl = ''.obs;

  var businessIdFile = Rxn<File>();
  var businessIdUrl = ''.obs;

  var insuranceIdFile = Rxn<File>();
  var insuranceIdUrl = ''.obs;

  var selectedService = ''.obs;
  var originalServiceType = ''.obs;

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

  // setting services
  void setService(String value) {
    selectedService.value = value;
  }

  void setInitialServiceType(String value) {
    originalServiceType.value = value;
    selectedService.value = value;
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

  Future<void> updateSaveBusinessDetails() async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      if (companyLogoUrl.value.isEmpty && logoFile.value == null) {
        MySnackBar.showError(
            title: 'Error saving business details. Please try again.');
        return;
      }
      if (businessIdUrl.value.isEmpty && businessIdFile.value == null) {
        MySnackBar.showError(
            title: 'Error saving business details. Please try again.');
        return;
      }
      if (insuranceIdUrl.value.isEmpty && insuranceIdFile.value == null) {
        MySnackBar.showError(
            title: 'Error saving business details. Please try again.');
        return;
      }
      if (wasteCollectionPermitUrl.value.isEmpty &&
          wasteCollectionPermitFile.value == null) {
        MySnackBar.showError(
            title: 'Error saving business details. Please try again.');
        return;
      }

      if (companyLogoUrl.value.isEmpty) {
        companyLogoUrl.value =
            (await _uploadLogoToStorage("companyLogo", logoFile)) ?? '';
      }
      if (businessIdUrl.value.isEmpty) {
        businessIdUrl.value =
            (await _uploadLogoToStorage("businessId", businessIdFile)) ?? '';
      }
      if (insuranceIdUrl.value.isEmpty) {
        insuranceIdUrl.value =
            (await _uploadLogoToStorage("insuranceId", insuranceIdFile)) ?? '';
      }
      if (wasteCollectionPermitUrl.value.isEmpty) {
        wasteCollectionPermitUrl.value = (await _uploadLogoToStorage(
                "wasteCollectionPermit", wasteCollectionPermitFile)) ??
            '';
      }

      // final location = await Utils.getAddressCordinates(address.value.trim());
      // final placemarks =
      //     await placemarkFromCoordinates(location.latitude, location.longitude);
      // final place = placemarks.first;

      // latitude.value = location.latitude.toString();
      // longitude.value = location.longitude.toString();

      Map<String, dynamic> businessInfo = {
        'companyName': companyNameController.text.trim(),
        'companyDescription': descriptionController.text.trim(),
        'companyAddress': address.value.trim(),
        'eirCode': eircodeController.text.trim(),
        // 'radius': double.parse(radiusController.text.trim()),
        'phoneNumber': phoneNumberController.text.trim(),
        'businessEmail': emailController.text.trim(),
        'businessHours': businessHours,
        'companyLogo': companyLogoUrl.value,
      };

      // Map<String, dynamic> coordinates = {
      //   'latitude': location.latitude,
      //   'longitude': location.longitude,
      //   'city': place.locality ?? '',
      // };

      Map<String, dynamic> businessDoc = {
        'businessId': businessIdUrl.value.isNotEmpty
            ? businessIdUrl.value
            : businessIdFile,
        'insuranceId': insuranceIdUrl.value.isNotEmpty
            ? insuranceIdUrl.value
            : insuranceIdFile,
        'wasteCollectionPermit': wasteCollectionPermitUrl.value,
      };

      // await _providerRepository.saveBusinessInfo(
      //     uid: uid, businessInfo: businessInfo, coordinates: coordinates);
      await _providerRepository.saveBusinessInfo(
        uid: uid,
        businessInfo: businessInfo,
        serviceType: selectedService.value,
      );

      await _providerRepository.saveBusinessDoc(
          uid: uid, businessDoc: businessDoc);

      await currentUserController.fetchProviderData();
      currentUserController.providerModel.refresh();
      currentUserController.skipSizes.refresh();

      Get.back();
      // Show success snack-bar
      MySnackBar.showSuccess(
          title: 'Success', message: 'Business details saved successfully!');
    } catch (e, s) {
      MySnackBar.showError(title: 'Error saving business details: $e');
      print("""Error saving business details: $e $s""");
    } finally {
      isLoading.value = false; //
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
        // print("-------------------------  ${ businessIdFile.value} -------- ${file.value}");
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
  void clearImage(Rxn<File> file) {
    file.value = null;
  }

  Future<String?> _uploadLogoToStorage(String type, Rxn<File>? file) async {
    if (file == null) return null;

    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      String fileName =
          '$type/$uid/${DateTime.now().millisecondsSinceEpoch}.jpg';
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
      await storageRef.putFile(file.value!);

      // Get download URL
      String downloadUrl = await storageRef.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      MySnackBar.showError(title: 'Error uploading logo: $e');
      return null;
    }
  }

  /// For Address Pick Up

  final addressPickUpController = Get.put(AddressPickupController());

  void setAddress(BuildContext context) {
    // final error = validateAddress(addressPickUpController.selectedAddress);
    //
    // if (!error) {
    //   return;
    // }

    if (addressPickUpController.selectedAddress.trim().isNotEmpty) {
      address.value = addressPickUpController.selectedAddress.trim();
      address.refresh();
      addressPickUpController.clearSelectedAddress();
      ("Selected Address = ${address.value}").log("Form Address");
    } else {
      addressPickUpController.clearSelectedAddress();
      MySnackBar.showWarning(
          title: 'Oh snap!',
          message: "Can't apply some route options. Try again");
    }
  }
}
