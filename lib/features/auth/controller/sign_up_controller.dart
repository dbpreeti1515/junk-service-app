import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/logging/logger.dart';
import '../repositories/auth_repository.dart';

class SignupController extends GetxController {
  final AuthRepository _authRepo = AuthRepository();
  final ProviderRepository _providerRepo = ProviderRepository();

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

    if (nameController.text.isEmpty &&
        passwordController.text.isEmpty &&
        confirmPasswordController.text.isEmpty &&
        emailController.text.isEmpty &&
        phoneController.text.isEmpty) {
      MySnackBar.showError(
          title: 'Error', message: 'Please enter all the required fields');
    } else if (nameController.text.isEmpty) {
      MySnackBar.showError(title: 'Error', message: 'UUPlease enter your name');
    } else if (emailController.text.isEmpty) {
      MySnackBar.showError(title: 'Error', message: 'Please enter your email');
    } else if (phoneController.text.isEmpty) {
      MySnackBar.showError(
          title: 'Error', message: 'Please enter your phone number');
    } else if (passwordController.text.isEmpty) {
      MySnackBar.showError(
          title: 'Error', message: 'Please enter your password');
    } else if (confirmPasswordController.text.isEmpty) {
      MySnackBar.showError(
          title: 'Error', message: 'Please confirm your password');
    } else if (phoneController.text.isEmpty) {
      MySnackBar.showError(
          title: 'Error', message: 'Please enter your phone number');
    }

    isSigningUp.value = true;

    try {
      // Registering user
      UserCredential userCredential =
          await _authRepo.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // getting user id
      String uid = userCredential.user!.uid;

      //saving authInfo
      await _providerRepo.saveAuthInfo(
        uid: uid,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        contact: phoneController.text.trim(),
      );

      MySnackBar.showSuccess(
        title: 'Success',
        message: 'Email Send to your email',
      );

      // Send email verification
      await _authRepo.sendEmailVerificationAndCheck().then((_) async {
        // Get.offNamed(AppRouter.signIn);
        Get.offNamed(AppRouter.businessDetails);

        MySnackBar.showSuccess(
          title: 'Success',
          message: 'Email Verification Completed',
        );

        await FirebaseFirestore.instance
            .collection('providers')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .update({
          'isRegistered': true,
        });
      });
    } catch (e) {
      TLoggerHelper.error('Sign-Up Error', e);
      MySnackBar.showError(
        title: 'Error',
        message: e.toString(),
      );
    } finally {
      isSigningUp.value = false;
    }
  }

  // Google Sign-In Function
  Future<void> signInWithGoogle(BuildContext context) async {
    isGoogleSigningIn.value = true; // Start loading

    try {
      final userCredential = await _authRepo.signInWithGoogle();

      if (userCredential == null) {
        // User canceled sign-in; do nothing
        return;
      }

      // MySnackBar.showSuccess(
      //   title: 'Success',
      //   message: 'Signed in with Google!',
      // );

      // Get.offAllNamed(AppRouter.businessDetails);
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
