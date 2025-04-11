import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../controllers/current_user_controller.dart';
import '../../settings/repositories/personal_info_repository.dart';

class PersonalInfoController extends GetxController {

  final CurrentUserController controller = Get.find();
  final PersonalInfoRepository _personalInfoRepo = PersonalInfoRepository();


  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  var isLoading1 = false.obs;
  var isEditingName = false.obs;
  var isEditingEmail = false.obs;
  var isEditingPhone = false.obs;
  var isEditingEirCode = false.obs;

  void saveChanges() async {
    // Check if any field has been changed
    if (nameController.text == controller.providerModel.value?.authInfo?.name &&
        emailController.text == controller.providerModel.value?.authInfo?.email &&
        phoneController.text == controller.providerModel.value?.authInfo?.contact) {


      // Show toast if no changes are detected
      Fluttertoast.showToast(
        msg: "No changes detected!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return; // Exit function early
    }

    isLoading1.value = true;

    await _personalInfoRepo.updateUser(
      name: nameController.text,
      email: emailController.text,
      contact: phoneController.text,
    );

    await controller.fetchProviderData();


    isEditingName.value = false;
    isEditingEmail.value = false;
    isEditingPhone.value = false;
    isEditingEirCode.value = false;

    isLoading1.value = false;

    // Show success message
    Fluttertoast.showToast(
      msg: "Profile updated successfully!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );

    Get.back(); // Go back after updating
  }


}