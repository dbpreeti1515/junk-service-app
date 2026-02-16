import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../data/notification/services/notification_services.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/repositories/auth_repository.dart';

class SplashController extends GetxController {
  String deviceToken = '';

  Future<bool> statusCheck() async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        print('Fetching profile for user: ${user.uid}');

        // Fetch the user document from Firestore
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('providers')
            .doc(user.uid)
            .get();

        // QuerySnapshot subCollection = await FirebaseFirestore.instance
        //     .collection('providers')
        //     .doc(user.uid)
        //     .collection('payment_history')
        //     .get();

        // log('Provider document: ${userDoc.data()}');

        // print('Provider doc exists: ${userDoc.data()}');

        if (userDoc.exists) {
          // log('Provider doc exists: ${userDoc.data()}');
          // log('Printing the subcollection data: ${subCollection.docs.map((e) => e.data()).toList()}');
          print("----- USER ID ---- ${userDoc.id}");
          // Check if the profileComplete field exists in Firestore
          bool status = userDoc['status'] ?? false;
          print('Is profile complete: $status');
          return status;
        } else {
          print('User document does not exist');
          return false;
        }
      } else {
        print('No user logged in');
        return false;
      }
    } catch (e, stacktrace) {
      print("*******************************");
      // Log the error for better clarity
      print('Error while checking if profile is complete: $e');
      print('Stacktrace: $stacktrace');
      return false;
    }
  }

  void startingPoint() {
    Future.delayed(const Duration(seconds: 3), () async {
      bool? value = await UserPreferenceStorage.getIsFirstTime();
      if (value == null) {
        Get.offNamed(AppRouter.onBoarding);
      } else {
        bool isloggedIn = await AuthRepository().isUserLoggedIn();
        print("~~~~~~~~isloggedIn $isloggedIn");
        if (isloggedIn) {
          bool status = await statusCheck();
          if (status) {
            // Get.offNamed(AppRouter.home);
            Get.offNamed(AppRouter.navigation);
          } else {
            Get.offNamed(AppRouter.signIn);
          }
        } else {
          Get.offNamed(AppRouter.signUp);
        }
      }
    });
  }

  Future<void> initializeNotifications(BuildContext context) async {
    try {
      deviceToken = await NotificationService().getToken() ?? '';
      print(
          "____________________________________DEVICE TOKEN____________________________________");
      print(deviceToken);
      if (kDebugMode) {
        print("Device Token: $deviceToken");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error getting device token: $e");
      }
    }
  }

  // void convertingPassIntoBycrypt() {
  //   final password = "Mike@123\$";

  //   // Generate bcrypt hash with cost 10
  //   final hashedPassword = BCrypt.hashpw(
  //     password,
  //     BCrypt.gensalt(logRounds: 10),
  //   );

  //   print("``````` Bcrypt Hash: $hashedPassword");
  // }

  @override
  void onInit() {
    super.onInit();
    startingPoint();

    // convertingPassIntoBycrypt();
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     initializeNotifications(Get.context!);
    //   });
  }
}
