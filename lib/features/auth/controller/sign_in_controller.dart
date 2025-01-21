import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/auth_repository.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/logging/logger.dart';
import '../../../utils/routing/router.dart';

class SignInController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isSignIn = false.obs;

  // Sign-In Function
  Future<void> signIn(BuildContext context) async {
    if (!signInFormKey.currentState!.validate()) return;

    isSignIn.value = true;

    try {
      // Register the user with Firebase
      await _authRepository.signInWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      MySnackBar.showSuccess(
        title: 'Success',
        message: 'Email Send to your email',
      );

      // Get.offNamed(AppRouter.home);
      Get.offNamed(AppRouter.navigation);

      MySnackBar.showSuccess(
        title: 'Success',
        message: 'Signed in successfully!',
      );
    } catch (e) {
      MySnackBar.showError(
        title: 'Error',
        message: e.toString(),
      );
      TLoggerHelper.error('Sign-Up Error', e);
    } finally {
      isSignIn.value = false;
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
