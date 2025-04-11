import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/auth_repository.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';

class EmailOtpController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final GlobalKey<FormState> emailFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  var isLoading = false.obs;

  Future<void> resetPassword() async {
    if (!emailFormKey.currentState!.validate()) return;

    if (emailController.text.isEmpty) {
      MySnackBar.showError(
          title: 'Error', message: 'Please enter an email address.');
      return;
    }
    isLoading.value = true;
    try {
      _authRepository
          .sendPasswordResetEmail(emailController.text)
          .then((value) {
        MySnackBar.showSuccess(
            title: 'Password reset email sent successfully.');
        isLoading.value = false;
      }).catchError((e) {
        MySnackBar.showError(message: e.toString(), title: 'Error');
        isLoading.value = false;
      });
    } catch (e) {
      MySnackBar.showError(message: e.toString(), title: 'Error');
      isLoading.value = false;
    }
  }
}
// @override
// void dispose() {
//   emailController.dispose();
//   super.dispose();
// }
