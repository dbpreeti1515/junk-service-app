import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/repositories/auth_repository.dart';

class SplashController extends GetxController {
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
        // log('User document: ${userDoc.data()}');

        // print('Provider doc exists: ${userDoc.data()}');

        if (userDoc.exists) {
          // log('Provider doc exists: ${userDoc.data()}');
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
            Get.offNamed(AppRouter.businessDetails);
          }
        } else {
          Get.offNamed(AppRouter.signUp);
        }
      }
    });
  }

  @override
  void onInit() {
    super.onInit();
    startingPoint();
  }
}
