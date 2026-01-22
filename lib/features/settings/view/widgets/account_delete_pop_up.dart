import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../utils/components/snackbar/my_snackbar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/routing/router.dart';

void showDeleteAccountDialog(
  BuildContext context,
) {
  final theme = Theme.of(context);
  showDialog(
    context: context,
    builder: (BuildContext contextt) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '🚨 Account Delete!',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Are you sure you want to delete your profile permanently?',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'This action is permanent and you cannot reactivate your account',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: TextButton.styleFrom(
                  side: BorderSide(color: AppColor.mainColor),
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Cancel',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColor.mainColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                width: AppSizer.width * 0.05,
              ),
              ElevatedButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  await deleteUserAccount(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.mainColor,
                  padding: EdgeInsets.symmetric(horizontal: 34, vertical: 11),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Delete',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

Future<void> deleteUserAccount(BuildContext context) async {
  try {
    context.loaderOverlay.show();
    print("🚀 Starting deleteUserAccount function");

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      MySnackBar.showError(title: 'Error', message: 'No user logged in');
      context.loaderOverlay.hide();
      print("❌ No user logged in");
      return;
    }

    // Handle re-authentication depending on the authentication provider
    if (user.providerData.isNotEmpty) {
      final provider = user.providerData[0].providerId;
      print("🔑 Checking provider: $provider");
      if (provider == 'password') {
        print("📱 Phone provider detected");
        context.loaderOverlay.hide();
        bool isReauthenticated = await _reauthenticateWithEmailPassword(user, context);
        if (isReauthenticated) {
          await _deleteAccount(user, context);
        } else {
          MySnackBar.showError(title: 'Error', message: 'Reauthentication failed.');
        }
      } else if (provider == 'google.com') {
        print("🌐 Google provider detected");
        await _reauthenticateWithGoogle(user, context).then((_) {
          print("✅ Re-authenticated via Google");
          return _deleteAccount(user, context);
        });
      } else if (provider == 'apple.com') {
        print("🍎 Apple provider detected");
        await _reauthenticateWithApple(user, context).then((_) {
          print("✅ Re-authenticated via Apple");
          return _deleteAccount(user, context);
        });
      }
    }
  } catch (e, s) {
    context.loaderOverlay.hide();

    MySnackBar.showError(
        title: 'Error', message: 'Failed to delete account:');
    print("💥 Error: $e $s");
  } finally {
    context.loaderOverlay.hide();
    print("🔚 Exiting deleteUserAccount function");
  }
}

// For Email and password re-authentication
Future<bool> _reauthenticateWithEmailPassword(
    User user, BuildContext context) async {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool isReauthenticated = false;

  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        title: const Text('Confirm Your Credentials'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter email' : null,
              ),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter password' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              side: BorderSide(color: AppColor.mainColor),
              backgroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.mainColor,
              padding: EdgeInsets.symmetric(horizontal: 34, vertical:10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                try {
                  context.loaderOverlay.show();
                  final credential = EmailAuthProvider.credential(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                  );
                  await user.reauthenticateWithCredential(credential);
                  isReauthenticated = true;
                  Navigator.of(context).pop();
                } catch (e) {
                  MySnackBar.showError(
                    title: 'Error',
                    message: 'Reauthentication failed. Please check credentials.',
                  );
                  isReauthenticated = false;
                } finally {
                  context.loaderOverlay.hide();
                }
              }
            },
            child: const Text('Verify', style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
  return isReauthenticated;
}

Future<void> _reauthenticateWithGoogle(User user, BuildContext context) async {
  try {
    context.loaderOverlay.show();
    final GoogleSignIn googleSignIn = GoogleSignIn();
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      context.loaderOverlay.hide();
      throw FirebaseAuthException(
          message: 'Google sign-in failed.', code: 'ERROR_SIGN_IN_FAILED');
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      accessToken: googleAuth.accessToken,
    );
    await user.reauthenticateWithCredential(credential);
  } catch (e) {
    context.loaderOverlay.hide();
    throw FirebaseAuthException(
        message: 'Failed to reauthenticate with Google: $e',
        code: 'ERROR_REAUTH_FAILED');
  }
}

Future<void> _reauthenticateWithApple(User user, BuildContext context) async {
  try {
    context.loaderOverlay.show();

    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    if (appleCredential.identityToken == null) {
      context.loaderOverlay.hide();
      throw FirebaseAuthException(
          message: 'Apple sign-in failed: missing identity token',
          code: 'ERROR_APPLE_TOKEN_MISSING');
    }

    final OAuthCredential credential = OAuthProvider("apple.com").credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );

    await user.reauthenticateWithCredential(credential);
  } on SignInWithAppleAuthorizationException catch (e) {
    context.loaderOverlay.hide();
    MySnackBar.showError(
      title: 'Apple Sign-in Error',
      message: e.message,
    );
    throw FirebaseAuthException(
      message: 'Failed to reauthenticate with Apple: ${e.message}',
      code: 'ERROR_REAUTH_FAILED',
    );
  } catch (e) {
    context.loaderOverlay.hide();
    MySnackBar.showError(
      title: 'Apple Sign-in Error',
      message: 'Failed to reauthenticate with Apple. Please try again.',
    );
    throw FirebaseAuthException(
        message: 'Failed to reauthenticate with Apple: $e',
        code: 'ERROR_REAUTH_FAILED');
  }
}

// Delete the account from Firestore and Firebase Authentication

Future<void> _deleteAccount(User user, BuildContext context) async {
  try {
    final userId = user.uid;
    print("🔑 User ID: $userId");

    // Debug: Show that we're starting the Firestore delete operation
    print("📝 Deleting account from Firestore...");

    // 1. Delete user document from the "users" collection
    await FirebaseFirestore.instance.collection('users').doc(userId).delete().then((_) {
      print("✅ User document deleted from Firestore!");
    }).catchError((e) {
      print("💥 Error during Firestore document delete: $e");
    });

    // 3. Debug: Show that we're starting the Firebase Authentication delete operation
    print("🗑️ Deleting user from Firebase Authentication...");

    // Delete the user from Firebase Authentication
    await user.delete();
    print("✅ User deleted from Firebase Authentication");

    // 4. Show success message
    MySnackBar.showSuccess(
      title: 'Success',
      message: "Account Deleted Successfully",
    );

    // Log the user out after successful deletion
    // await AuthRepository().logout();

    // Optionally clear all controllers
    Get.offAllNamed(AppRouter.signIn);

    // Debug: Show that we're about to navigate to the sign-in screen
    print("🔄 Navigating to sign-in screen...");

    // Hide loader overlay after successful deletion
    context.loaderOverlay.hide();

    print("✅ Account deletion process completed");

  } catch (e) {
    print("💥 Error: $e");

    // Hide loader overlay if an error occurred
    context.loaderOverlay.hide();
  }
}



// Future<void> _deleteAccount(User user, BuildContext context) async {
//   try {
//     final userId = user.uid;
//     print("🔑 User ID: $userId");
//
//     // Debug: Show that we're starting the Firestore update operation
//     print("📝 Deleting account from Firestore...");
//
//     await FirebaseFirestore.instance.collection('users').doc(userId).update({
//       'isRegistered': false,
//       'isAccountDeleted': true,
//       'accountDeletedAt': DateTime.now().toIso8601String(),
//     }).then((_) {
//       print("✅ Firestore update successful!");
//     }).catchError((e) {
//       print("💥 Error during Firestore update: $e");
//     });
//
//     // Debug: Show that we're starting the Firebase Authentication delete operation
//     print("🗑️ Deleting user from Firebase Authentication...");
//
//     // Delete from Firebase Authentication
//     await user.delete();
//     print("✅ User deleted from Firebase Authentication");
//
//     // Show success message
//     MySnackBar.showSuccess(
//         title: 'Success',
//         message: "Account Deleted Successfully",
//     );
//     await AuthRepository().logout();
//     // Get.delete<CurrentUserController>(); // Navigate to login or initial screen
//     Get.deleteAll();
//     // Debug: Show that we're about to navigate to the sign-in screen
//     print("🔄 Navigating to sign-in screen...");
// //
//     // Hide loader overlay after successful deletion
//     context.loaderOverlay.hide();
//     print("✅ Account deletion process completed");
//   } catch (e) {
//     print("💥 Error: $e");
//
//     // Hide loader overlay if an error occurred
//     context.loaderOverlay.hide();
//   }
// }
