import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/logging/logger.dart';
import '../repositories/auth_repository.dart';

class SignupController extends GetxController {
  final AuthRepository _authRepo = AuthRepository();

  // Form Key
  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  // Controllers for Input Fields
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Loading States
  var isSigningUp = false.obs;
  var isGoogleSigningIn = false.obs;

  // Sign-Up Function
  Future<void> signUp(BuildContext context) async {
    if (!signUpFormKey.currentState!.validate()) return;

    isSigningUp.value = true;

    try {
      // Register the user with Firebase
      await _authRepo.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      MySnackBar.showSuccess(
        title: 'Success',
        message: 'Account created successfully!',
      );

      Get.offNamed(AppRouter.businessDetails);
    } catch (e) {
      MySnackBar.showError(
        title: 'Error',
        message: e.toString(),
      );
      TLoggerHelper.error('Sign-Up Error', e);
    } finally {
      isSigningUp.value = false;
    }
  }

  // Google Sign-In Function
  Future<void> signInWithGoogle(BuildContext context) async {
    isGoogleSigningIn.value = true; // Start loading

    try {
      await _authRepo.signInWithGoogle();

      MySnackBar.showSuccess(
        title: 'Success',
        message: 'Signed in with Google!',
      );

      Get.offAllNamed(AppRouter.businessDetails);
    } catch (e) {
      MySnackBar.showError(
        title: 'Error',
        message: e.toString(),
      );
      TLoggerHelper.error('Google Sign-in  Error', e);
    } finally {
      isGoogleSigningIn.value = false;
    }
  }
}
