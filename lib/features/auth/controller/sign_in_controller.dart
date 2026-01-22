import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/auth_repository.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/logging/logger.dart';

class SignInController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isSignIn = false.obs;
  var isGoogleSigningIn = false.obs;
  var isAppleSigningIn = false.obs;

  // Sign-In Function
  Future<void> signIn(BuildContext context) async {
    if (isSignIn.value) return;

    if (!signInFormKey.currentState!.validate()) return;

    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      MySnackBar.showError(
        title: 'Error',
        message: emailController.text.isEmpty
            ? passwordController.text.isEmpty
            ? 'Please enter email and password'
            : 'Please enter your email'
            : 'Please enter your password',
      );
      return;
    }

    isSignIn.value = true;

    try {
      User? user = await _authRepository.signInWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (user == null) {
        throw Exception("Authentication failed. User not found.");
      }

      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('providers')
          .doc(user.uid)
          .get();

      if (!userDoc.exists) {
        await FirebaseAuth.instance.signOut();
        throw Exception("Access denied. Only registered providers can log in.");
      }

      Map<String, dynamic>? userData = userDoc.data() as Map<String, dynamic>?;

      if (userData == null || !userData.containsKey('authInfo')) {
        await FirebaseAuth.instance.signOut();
        throw Exception("Access denied. User authentication info is missing.");
      }

      Map<String, dynamic>? authInfo = userData['authInfo'] as Map<String, dynamic>?;

      if (authInfo == null || !authInfo.containsKey('userType')) {
        await FirebaseAuth.instance.signOut();
        throw Exception("Access denied. User type field is missing.");
      }

      String userType = authInfo['userType'] ?? "";

      if (userType != "provider") {
        await FirebaseAuth.instance.signOut();
        throw Exception("Access denied. Only providers can log in.");
      }
     if (user.emailVerified == false){
       MySnackBar.showSuccess(
         title: 'Success',
         message: 'Verification Email Sent!',
       );
     }

     // else{
     //   MySnackBar.showSuccess(
     //     title: 'Success',
     //     message: 'Sign in Successfully!',
     //   );
     // }
      // Navigate to the home screen
      // Get.offAllNamed(AppRouter.navigation);

    } catch (e) {
      if (e.toString().contains('invalid-email')) {
        MySnackBar.showError(title: 'Error', message: 'Invalid Email');
      } else if (e.toString().contains('wrong-password')) {
        MySnackBar.showError(title: 'Error', message: 'Incorrect Password');
      } else {
        MySnackBar.showError(title: 'Error', message: 'Enter Valid Credentials');
      }
      TLoggerHelper.error('Sign-In Error', e);
    } finally {
      isSignIn.value = false;
    }
  }
  Future<void> signInWithGoogle(BuildContext context) async {
    isGoogleSigningIn.value = true; // Start loading

    try {
      final userCredential = await _authRepository.signInWithGoogle();

      if (userCredential == null) {
        // User canceled sign-in; do nothing
        return;
      }

      // MySnackBar.showSuccess(
      //   title: 'Success',
      //   message: 'Signed in with Google!',
      // );

      // Get.offAllNamed(AppRouter.navigation);
    } catch (e) {
      TLoggerHelper.error('Google Sign-in  Error', e);
    } finally {
      isGoogleSigningIn.value = false;
    }
  }

  Future<void> signInWithApple(BuildContext context) async {
    isAppleSigningIn.value = true; // Start loading

    try {
      // Pass isSignUpFlow: false since this is sign in screen
      // But if user is new, account will be created automatically
      final userCredential = await _authRepository.signInWithApple(isSignUpFlow: false);

      if (userCredential == null) {
        // User canceled sign-in; do nothing
        return;
      }

      // Navigation is handled in auth_repository based on user status
    } catch (e) {
      MySnackBar.showError(
        title: 'Error',
        message: e.toString(),
      );
      TLoggerHelper.error('Apple Sign-in Error', e);
    } finally {
      isAppleSigningIn.value = false;
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
