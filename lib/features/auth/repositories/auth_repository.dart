import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../data/exceptions/app_exception.dart';
import '../../../data/exceptions/firebase_auth_exception.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/logging/logger.dart';
import '../../../utils/routing/router.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  // String deviceToken = '';
  //
  // AuthRepository(){
  //   getDeviceToken();
  // }

  // Future getDeviceToken() async {
  //   deviceToken = await NotificationServices().getDeviceToken();
  // }

  Future<bool> isUserLoggedIn() async {
    try {
      User? user = _auth.currentUser;
      return user != null;
    } catch (e) {
      // Handle any unexpected errors
      MySnackBar.showError(
        title: 'Failed to check login status: ${e.toString()}',
      );
      return false;
    }
  }

  // Email and Password Sign-Up
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password) async {
    if (!isValidEmail(email)) {
      throw AppExceptions('The email address is not valid.');
    }
    try {
      return await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      TLoggerHelper.error('Email Sign-Up Error', e);
      throw AppFirebaseAuthException(e.code).message;
    } catch (e) {
      TLoggerHelper.error('Unknown Error during Sign-Up', e);
      throw 'An unknown error occurred: $e';
    }
  }

  // Email Verification
  Future<void> sendEmailVerificationAndCheck({bool resend = false}) async {
    try {
      User? user = _auth.currentUser;
      if (user == null) {
        throw Exception('No user is currently logged in.');
      }
      if (!user.emailVerified) {
        await user.sendEmailVerification();
        if (!resend) {
          Get.toNamed(AppRouter.emailVerification, arguments: user.email);
        }
      } else {
        return;
      }
      bool isVerified = false;

      int retries = 0;
      const maxRetries = 20; // Adjust as needed

      while (!isVerified && retries < maxRetries) {
        await Future.delayed(const Duration(seconds: 3));
        retries++;
        await user?.reload();
        user = FirebaseAuth.instance.currentUser;
        isVerified = user?.emailVerified ?? false;
      }

      if (!isVerified) {
        throw TimeoutException('Email verification timed out.');
      }
    } catch (e) {
      TLoggerHelper.error('Email Verification Error', e);
      throw 'An error occurred during email verification: $e';
    }
  }

  // Email and Password Sign-In
  Future<User?> signInWithEmailAndPassword(
      String email, String password) async {
    if (!isValidEmail(email)) {
      throw AppExceptions('The email address is not valid.');
    }

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);

      User? user = userCredential.user;
      if (user != null) {
        sendEmailVerificationAndCheck().then((value) async {
          // Get.offAllNamed(AppRouter.businessDetails);
          // MySnackBar.showSuccess(
          //     title: 'Success', message: 'Email Verification Completed');

          DocumentSnapshot userDoc = await FirebaseFirestore.instance
              .collection('providers')
              .doc(user.uid)
              .get();

          await FirebaseFirestore.instance
              .collection('providers')
              .doc(user.uid)
              .update({
            'isRegistered': true,
          });

          if (userDoc.exists) {
            bool status = userDoc['status'] ?? false;
            print('Status ----- $status');
            if (status) {
              // updateFcmToken(user.uid);
              print('Form----Status ----- $status');
              Get.offNamed(AppRouter.navigation);
              // Login successful
              MySnackBar.showSuccess(
                title: 'Success',
                message: 'Signed in successfully!',
              );
            } else {
              Get.offAllNamed(AppRouter.businessDetails);
              return user;
            }
          }
        });
      } else {
        throw Exception("Authentication failed. User not found.");
      }
      return user;
    } on FirebaseAuthException catch (e) {
      TLoggerHelper.error('Email Sign-In Error', e);
      throw AppFirebaseAuthException(e.code).message;
    } catch (e) {
      TLoggerHelper.error('Unknown Error during Sign-In', e);
      throw 'An unknown error occurred: $e';
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        return null; // User canceled sign-in
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      User? user = userCredential.user;

      if (user == null) {
        return null;
      }

      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('providers')
          .doc(user.uid)
          .get();

      if (userDoc.exists) {
        bool status = userDoc['status'] ?? false;
        print('Status ----- $status');
        if (status) {
          // updateFcmToken(user.uid);
          print('Form----Status ----- $status');
          Get.offNamed(AppRouter.navigation);
          // Login successful
          MySnackBar.showSuccess(
            title: 'Success',
            message: 'Signed in successfully!',
          );
        } else {
          Get.offAllNamed(AppRouter.businessDetails);
          // return userCredential;
        }
        return userCredential; // User exists, return credential
      } else {
        // Create a new user in Firestore
        await FirebaseFirestore.instance
            .collection('providers')
            .doc(user.uid)
            .set({
          'isRegistered': true,
          'status': false,
          'authInfo': {
            'email': user.email ?? '',
            'name': user.displayName ?? '',
            'userId': user.uid,
            'contact': '',
            'profileImage': user.photoURL ?? '',
            'userType': 'provider',
            'createdAt': FieldValue.serverTimestamp(),
          },
        });

        return userCredential; // New user created and signed in
      }
    } on FirebaseAuthException catch (e) {
      TLoggerHelper.error('Google Sign-In Error', e);
      throw AppFirebaseAuthException(e.code).message;
    } catch (e) {
      TLoggerHelper.error('Unknown Error during Google Sign-In', e);
      throw 'An unknown error occurred: $e';
    }
  }

  // Google Sign-In
  // Future<UserCredential?> signInWithGoogle() async {
  //   try {
  //     final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
  //     if (googleUser == null) return null;
  //
  //     final GoogleSignInAuthentication googleAuth =
  //         await googleUser.authentication;
  //     final credential = GoogleAuthProvider.credential(
  //       accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );
  //
  //     return await _auth.signInWithCredential(credential);
  //   } on FirebaseAuthException catch (e) {
  //     TLoggerHelper.error('Google Sign-In Error', e);
  //     throw AppFirebaseAuthException(e.code).message;
  //   } catch (e) {
  //     TLoggerHelper.error('Unknown Error during Google Sign-In', e);
  //     throw 'An unknown error occurred: $e';
  //   }
  // }

  // Logout
  Future<void> logout() async {
    try {
      await GoogleSignIn().signOut();
      await _auth.signOut();
    } catch (e) {
      TLoggerHelper.error('Logout Error', e);
      throw 'An error occurred during logout';
    }
  }

  // -- Reset Password via Email link --

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(email);
  }

  // Send email

  Future<void> sendPasswordResetEmail(String email) async {
    if (!isValidEmail(email)) {
      throw 'The email address is not valid.';
    }
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } catch (e) {
      throw Exception('An unexpected error occurred.');
    }
  }
}
