import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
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

  // Toggle the open/closed status for a specific day
  void toggleBusinessDay(String day, bool isOpen) {
    businessHours[day]!['open'] = isOpen;
    if (!isOpen) {
      businessHours[day]!['openingTime'] = '';
      businessHours[day]!['closingTime'] = '';
    }
    businessHours.refresh();
  }

  // Set the opening or closing time for a specific day
  void setBusinessHours(String day, String field, String time) {
    businessHours[day]![field] = time;
    businessHours.refresh();
  }

  var isLoading = false.obs;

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

      Map<String, dynamic> businessInfo = {
        'companyName': companyNameController.text.trim(),
        'companyDescription': descriptionController.text.trim(),
        'companyAddress': addressController.text.trim(),
        'eirCode': eircodeController.text.trim(),
        'phoneNumber': phoneNumberController.text.trim(),
        'businessEmail': emailController.text.trim(),
        'businessHours': businessHours,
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
}
