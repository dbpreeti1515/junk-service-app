import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:junk_removal_provider/data/notification/services/notification_services.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';
import '../../../data/exceptions/app_exception.dart';
import '../../../data/exceptions/firebase_auth_exception.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/constants/app_utils.dart';
import '../../../utils/logging/logger.dart';
import '../../../utils/routing/router.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  final providerRepository = ProviderRepository();

  User? get currentUser => _auth.currentUser;

  String deviceToken = '';

  AuthRepository() {
    getDeviceToken();
  }

  Future getDeviceToken() async {
    deviceToken = await NotificationService().getToken();
  }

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

  Future<void> updateFcmToken(String userId) async {
    await getDeviceToken();
    try {
      // Reference to the user document in Firestore
      DocumentReference userRef =
          _firestore.collection('providers').doc(userId);
      DocumentSnapshot userDoc = await userRef.get();

      List<String> existingTokens =
          List<String>.from(userDoc['fcmTokens'] ?? []);

      // Update the FCM token field in the document
      if (!existingTokens.contains(deviceToken)) {
        existingTokens.add(deviceToken);
      }

      await userRef.update({'fcmTokens': existingTokens});
      await providerRepository.syncGeoFenceFcmTokens(userId);

      print('FCM token updated successfully!');
      print('IN AUTH REPO FUNCTION FCM TOKEN: $deviceToken');
    } catch (e) {
      print('Error updating FCM token: $e');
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
              print('Form----Status ----- $status');
              updateFcmToken(user.uid);

              final data = userDoc.data() as Map<String, dynamic>;
              final serviceDetails = data['serviceDetails'];
              if (serviceDetails != null &&
                  serviceDetails['routingKey'] != null) {
                List<String> routingKeys = [];

                for (var rk in serviceDetails['routingKey']) {
                  final keys = List<String>.from(rk['keys'] ?? []);
                  routingKeys.addAll(keys);
                }

                NotificationService().subscribeToRoutingKeyTopics(routingKeys);

                print(
                    'Subscribed to routing key topics------------------------------->: $routingKeys');
              }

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
    await getDeviceToken();
    print("SIGN IN WITH GOOGLE --- Device Token: $deviceToken");

    try {
      await _googleSignIn.signOut();
      await _auth.signOut();

      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        print('Google sign-in was cancelled by user.');
        return null; // User canceled sign-in
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      if (googleAuth.accessToken == null || googleAuth.idToken == null) {
        throw 'Google token retrieval failed. Please try again.';
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user == null) {
        print("user is null-----------------");
        return null;
      }

      print("********Google********** USer ID: ${user.uid}");

      DocumentReference userRef =
          FirebaseFirestore.instance.collection('providers').doc(user.uid);
      DocumentSnapshot userDoc = await userRef.get();

      if (userDoc.exists) {
        final bool status = userDoc['status'] ?? false;
        print('------> Existing User Status: $status');

        List<String> existingTokens =
            List<String>.from(userDoc['fcmTokens'] ?? []);

        if (!existingTokens.contains(deviceToken)) {
          existingTokens.add(deviceToken);
          await userRef.update({'fcmTokens': existingTokens});
        }

        final data = userDoc.data() as Map<String, dynamic>;
        final serviceDetails = data['serviceDetails'];
        if (serviceDetails != null && serviceDetails['routingKey'] != null) {
          List<String> routingKeys = [];

          for (var rk in serviceDetails['routingKey']) {
            final keys = List<String>.from(rk['keys'] ?? []);
            routingKeys.addAll(keys);
          }

          NotificationService().subscribeToRoutingKeyTopics(routingKeys);

          print(
              'GOOGLE LOGIN Subscribed to routing key topics------------------------------->: $routingKeys');

          print("Form----Status ----- $status");
          if (status) {
            MySnackBar.showSuccess(
              title: 'Success',
              message: 'Signed in successfully!',
            );
            Get.offNamed(AppRouter.navigation);
          } else {
            MySnackBar.showSuccess(
              title: 'Success',
              message: 'Signed in successfully!',
            );
            Get.offAllNamed(AppRouter.businessDetails);
          }
          return userCredential; // User exists, return credential
        }
      } else {
        print('(((((((((((((((((((Creating new user in Firestore..');
        String formattedCreatedAt = AppUtils.formattedCreatedAt();
        // Create a new user in Firestore
        await FirebaseFirestore.instance
            .collection('providers')
            .doc(user.uid)
            .set({
          'fcmTokens': [deviceToken],
          'isRegistered': true,
          'status': false,
          'authInfo': {
            'email': user.email ?? '',
            'name': user.displayName ?? '',
            'userId': user.uid,
            'contact': '',
            'profileImage': user.photoURL ?? '',
            'userType': 'provider',
            'createdAt': formattedCreatedAt,
          },
          'totalEarn': 0.0,
          'isPushNotificationEnabled': true,
          'isAvailableJobsEnabled': true,
          'isBidConfirmEnabled': true,
        });

        Get.offAllNamed(AppRouter.businessDetails);

        return userCredential;
      }
    } on FirebaseAuthException catch (e) {
      TLoggerHelper.error('Google Sign-In Error', e);
      throw AppFirebaseAuthException(e.code).message;
    } catch (e) {
      TLoggerHelper.error('Unknown Error during Google Sign-In', e);
      throw 'An unknown error occurred: $e';
    }
    return null;
  }

  Future<UserCredential?> signInWithApple({bool isSignUpFlow = false}) async {
    await getDeviceToken();
    print("SIGN IN WITH APPLE --- Device Token: $deviceToken");

    try {
      // Sign out any existing sessions
      await _auth.signOut();

      // Request Apple Sign In
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      if (appleCredential.identityToken == null) {
        print('Apple sign-in failed: identityToken is null');
        return null;
      }

      // Create OAuth credential
      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      // Sign in with Firebase
      final UserCredential userCredential =
          await _auth.signInWithCredential(oauthCredential);
      final User? user = userCredential.user;

      if (user == null) {
        print("user is null-----------------");
        return null;
      }

      print("********Apple********** User ID: ${user.uid}");

      DocumentReference userRef =
          FirebaseFirestore.instance.collection('providers').doc(user.uid);
      DocumentSnapshot userDoc = await userRef.get();

      // Check if user exists in Firestore
      if (userDoc.exists) {
        final bool status = userDoc['status'] ?? false;
        print('------> Existing User Status: $status');

        List<String> existingTokens =
            List<String>.from(userDoc['fcmTokens'] ?? []);

        if (!existingTokens.contains(deviceToken)) {
          existingTokens.add(deviceToken);
          await userRef.update({'fcmTokens': existingTokens});
        }

        // Update user info if Apple provided it (first time sign in)
        if (appleCredential.email != null ||
            appleCredential.givenName != null) {
          Map<String, dynamic> updateData = {};

          if (appleCredential.email != null && user.email == null) {
            // Update email if it was provided and not already set
            await user.updateEmail(appleCredential.email!);
            updateData['authInfo.email'] = appleCredential.email!;
          }

          if (appleCredential.givenName != null ||
              appleCredential.familyName != null) {
            String fullName = '';
            if (appleCredential.givenName != null) {
              fullName = appleCredential.givenName!;
            }
            if (appleCredential.familyName != null) {
              fullName = fullName.isEmpty
                  ? appleCredential.familyName!
                  : '$fullName ${appleCredential.familyName!}';
            }
            if (fullName.isNotEmpty) {
              updateData['authInfo.name'] = fullName;
            }
          }

          if (updateData.isNotEmpty) {
            await userRef.update(updateData);
          }
        }

        final data = userDoc.data() as Map<String, dynamic>;
        final serviceDetails = data['serviceDetails'];
        if (serviceDetails != null && serviceDetails['routingKey'] != null) {
          List<String> routingKeys = [];

          for (var rk in serviceDetails['routingKey']) {
            final keys = List<String>.from(rk['keys'] ?? []);
            routingKeys.addAll(keys);
          }

          NotificationService().subscribeToRoutingKeyTopics(routingKeys);

          print(
              'APPLE LOGIN Subscribed to routing key topics------------------------------->: $routingKeys');
        }

        print("Form----Status ----- $status");
        if (status) {
          MySnackBar.showSuccess(
            title: 'Success',
            message: 'Signed in successfully!',
          );
          Get.offNamed(AppRouter.navigation);
        } else {
          MySnackBar.showSuccess(
            title: 'Success',
            message: 'Signed in successfully!',
          );
          Get.offAllNamed(AppRouter.businessDetails);
        }
        return userCredential; // User exists, return credential
      } else {
        // New user - create account in Firestore
        print('(((((((((((((((((((Creating new user in Firestore with Apple..');
        String formattedCreatedAt = AppUtils.formattedCreatedAt();

        // Get name from Apple credential or use email as fallback
        String userName = '';
        if (appleCredential.givenName != null ||
            appleCredential.familyName != null) {
          if (appleCredential.givenName != null) {
            userName = appleCredential.givenName!;
          }
          if (appleCredential.familyName != null) {
            userName = userName.isEmpty
                ? appleCredential.familyName!
                : '$userName ${appleCredential.familyName!}';
          }
        }
        if (userName.isEmpty) {
          userName = appleCredential.email ?? user.email ?? 'Apple User';
        }

        // Create a new user in Firestore
        await FirebaseFirestore.instance
            .collection('providers')
            .doc(user.uid)
            .set({
          'fcmTokens': [deviceToken],
          'isRegistered': true,
          'status': false,
          'authInfo': {
            'email': appleCredential.email ?? user.email ?? '',
            'name': userName,
            'userId': user.uid,
            'contact': '',
            'profileImage': user.photoURL ?? '',
            'userType': 'provider',
            'createdAt': formattedCreatedAt,
          },
          'totalEarn': 0.0,
          'isPushNotificationEnabled': true,
          'isAvailableJobsEnabled': true,
          'isBidConfirmEnabled': true,
        });

        // If signing in from Sign In screen (not sign up flow), this is a new account creation
        // Navigate to business details to complete registration
        Get.offAllNamed(AppRouter.businessDetails);

        return userCredential;
      }
    } on SignInWithAppleAuthorizationException catch (e) {
      TLoggerHelper.error('Apple Sign-In Authorization Error', e);
      if (e.code == AuthorizationErrorCode.canceled) {
        print('Apple sign-in was cancelled by user.');
        return null; // User canceled sign-in
      } else if (e.code == AuthorizationErrorCode.unknown) {
        // Error 1000 - usually means configuration issue
        String errorMessage = 'Sign in with Apple is not properly configured. '
            'Please ensure the app is configured in Xcode with Sign in with Apple capability '
            'and that your Apple Developer account has Sign in with Apple enabled.';
        throw errorMessage;
      } else if (e.code == AuthorizationErrorCode.invalidResponse) {
        throw 'Invalid response from Apple. Please try again.';
      } else if (e.code == AuthorizationErrorCode.notHandled) {
        throw 'Sign in with Apple is not available on this device.';
      } else if (e.code == AuthorizationErrorCode.failed) {
        throw 'Sign in with Apple failed. Please try again.';
      }
      throw 'Apple sign-in failed: ${e.message ?? 'Unknown error'}';
    } on FirebaseAuthException catch (e) {
      TLoggerHelper.error('Apple Sign-In Error', e);
      throw AppFirebaseAuthException(e.code).message;
    } catch (e) {
      TLoggerHelper.error('Unknown Error during Apple Sign-In', e);
      throw 'An unknown error occurred: $e';
    }
  }

  /// Deleting the fcm token
  Future<void> removeFcmToken(String userId) async {
    try {
      // Delete token from FCM
      await FirebaseMessaging.instance.deleteToken();

      // Remove from Firestore
      DocumentReference userRef =
          _firestore.collection('providers').doc(userId);
      DocumentSnapshot userDoc = await userRef.get();

      List<String> existingTokens =
          List<String>.from(userDoc['fcmTokens'] ?? []);
      existingTokens.remove(deviceToken);

      await userRef.update({'fcmTokens': existingTokens});
      await providerRepository.syncGeoFenceFcmTokens(userId);

      print('FCM token removed successfully!');
    } catch (e) {
      print('Error updating FCM token: $e');
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await removeFcmToken(currentUser!.uid);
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
