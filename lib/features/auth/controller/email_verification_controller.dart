import 'package:flutter/material.dart';
import 'package:get/get.dart';
 import '../../../utils/components/snackbar/my_snackbar.dart';
import '../repositories/auth_repository.dart';

class EamilVerifactionScreenController extends GetxController {
  final AuthRepository authRepository = Get.put(AuthRepository());
  TextEditingController emailController = TextEditingController();
  RxBool isLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  Future resendEmailVerification() async {
    try {
      isLoading.value = true;
      authRepository.sendEmailVerificationAndCheck(resend: true).then((value) {
        isLoading.value = false;
        MySnackBar.showSuccess(title: "Email sent successfully");
      }).catchError((e) {
        MySnackBar.showError(title: e.toString());
        isLoading.value = false;
      });
    } catch (e) {
      isLoading.value = false;
    }
  }
}
