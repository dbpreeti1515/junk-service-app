import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/current_user_controller.dart';
import '../../../data/notification/controller/notification_controller.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/constants/app_utils.dart';
import '../../../utils/routing/router.dart';
import '../../auth/model/provider_model.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../navigation/controller/navigation_controller.dart';
import '../../navigation/view/navigation_menu.dart';
import '../../../data/notification/services/email_service.dart';

class PlacedBidController extends GetxController {
  final TextEditingController bidAmountController = TextEditingController();
  final CurrentUserController currentUserController = Get.find();
  final NotificationController notificationController =
      Get.put(NotificationController());

  RxDouble companyShare = 0.0.obs;
  RxDouble creditCardFee = 0.0.obs;
  RxDouble yourShare = 0.0.obs;

  var isLoading = false.obs;

  double companySharePercentage =
      0.0; // final double companySharePercentage = 15.0;  // Company share (15%)
  double creditCardFeePercentage =
      0.0; // final double creditCardFeePercentage = 3.0;  //Credit card fee (3%)

  @override
  void onInit() {
    super.onInit();
    fetchShareDetails();
    bidAmountController.addListener(() {
      calculateShares(bidAmountController.text);
    });
  }

  void fetchShareDetails() {
    FirebaseFirestore.instance
        .collection('admins')
        .doc('ditE4hF6hWUQuaoABvsN')
        .get()
        .then((doc) {
      if (doc.exists) {
        Map<String, dynamic> data = doc.data()!['sharesDetail'];
        companySharePercentage = data['companyShare'].toDouble();
        creditCardFeePercentage = data['creditCardFee'].toDouble();
      }
      print('Share Details: ${doc.data()?['sharesDetail']}');
    });
  }

  void calculateShares(String value) {
    double bidAmount = double.tryParse(value) ?? 0.0;
    companyShare.value = (bidAmount * companySharePercentage) / 100;
    creditCardFee.value = (bidAmount * creditCardFeePercentage) / 100;
    yourShare.value = bidAmount - (companyShare.value + creditCardFee.value);
  }

  void setInitialBidAmount(String bidAmount) {
    bidAmountController.text = bidAmount;
    calculateShares(bidAmount);
  }

  // PLACE BID FLOW
  double _calculateAverageRating(List<Reviews> reviewsList) {
    if (reviewsList.isEmpty) return 0.0;
    double totalRating = 0;
    for (var review in reviewsList) {
      totalRating += review.rating ?? 0;
    }
    return totalRating / reviewsList.length;
  }

  Future<void> placeBid(BuildContext context, String junkRequestId,
      String junkType, String origin) async {
    try {
      isLoading.value = true;
      final dashboardController = Get.find<DashboardController>();

      if (dashboardController.providerModel.value == null) {
        MySnackBar.showError(
          title: "Error",
          message: "Provider data not found!",
        );

        return;
      }

      String bidAmount = bidAmountController.text.trim();
      // String notes = notesController.text.trim();

      if (bidAmount.isEmpty) {
        MySnackBar.showWarning(
          title: "Error",
          message: "Bid amount cannot be empty!",
        );
        return;
      }
      if (bidAmount.length > 10) {
        MySnackBar.showWarning(
          title: "Error",
          message: "Bid amount cannot exceed 10 digits.",
        );
        return;
      }

      DocumentReference junkRequestRef = FirebaseFirestore.instance
          .collection("junk_requests")
          .doc(junkRequestId);

      DocumentSnapshot snapshot = await junkRequestRef.get();

      String oppositeUserId = snapshot.get('userId');

      print('oppositeUserId ----------- $oppositeUserId');
      await currentUserController.fetchUserById(oppositeUserId);
      final oppData = currentUserController.userModel.value;

      print("------ OPP FCM TOKEN ${oppData?.fcmTokens}");
      print(
          "------ oppData?.isPushNotification ${oppData?.isPushNotification}");

      if (oppData?.fcmTokens != null && oppData!.fcmTokens!.isNotEmpty) {
        print("---- Token is not empty ------ ");
        if (oppData.isPushNotification == true) {
          print("-------- Notification condition met, sending notification");
          for (var token in oppData.fcmTokens ?? []) {
            await notificationController.sendPushNotification(
              token: token,
              title: 'New Bid Placed on $junkType',
              body: 'You have a new bid on your junk request from a company.',
              senderId:
                  currentUserController.providerModel.value?.authInfo?.userId,
              receiverId: [oppositeUserId],
              sentBy: 'provider',
              saveToFirestore: false,
            );
          }

          final userEmail = oppData.authInfo?.email;
          if (userEmail != null && userEmail.isNotEmpty) {
            String formattedTimestamp = AppUtils.formattedCreatedAt();
            await EmailService.sendQuotePlacedEmail(
              targetEmails: [userEmail],
              jobType: 'Junk Removal',
              jobTitle: snapshot.get('junkType') ?? 'Junk Request',
              quoteAmount: bidAmount,
              quotePlacedOn: formattedTimestamp,
              // wasteType: junkType
            );
          }
          // Save notification once after sending to all tokens
          await notificationController.saveNotificationData(
            senderId:
                currentUserController.providerModel.value?.authInfo?.userId,
            receiverId: [oppositeUserId],
            title: 'New Bid Placed on $junkType',
            body: 'You have a new bid on your junk request from a company.',
            sentBy: 'provider',
          );
        } else {
          print("---- else else Token is empty ------ ");
          final docRef =
              FirebaseFirestore.instance.collection('notifications').doc();

          await docRef.set({
            'id': docRef.id,
            'senderId':
                currentUserController.providerModel.value?.authInfo?.userId,
            'receiverId': [oppositeUserId],
            'title': 'New Bid Placed on $junkType',
            'message':
                'You have a new bid on your junk request from a company.',
            'createdAt': DateTime.now().toIso8601String(),
            'sentBy': 'provider',
          });
          print("------Notification saved successfully!");
        }
      } else {
        print("-------- Notification condition not met");
      }

      // Provider Info
      var providerModel = dashboardController.providerModel.value;

      String formattedTimestamp = AppUtils.formattedCreatedAt();

      String providerId = providerModel?.authInfo?.userId ?? "";
      String companyName = providerModel?.businessInfo?.companyName ?? "";
      String companyLogo = providerModel?.businessInfo?.companyLogo ?? "";
      double ratings = _calculateAverageRating(providerModel?.reviews ?? []);
      double totalRatings = providerModel?.reviews?.length.toDouble() ?? 0.0;

      print("------ RATINGS ${ratings}");

      Map<String, dynamic> newBid = {
        "bidAmount": bidAmount,
        "bidStatus": "Pending",
        "companyName": companyName,
        "companyLogo": companyLogo,
        "providerId": providerId,
        // "notes": notes,
        "junkRequestId": junkRequestId,
        "timestamp": formattedTimestamp,
        "ratings": ratings,
        "compliments": totalRatings,
      };

      if (snapshot.exists) {
        List<dynamic> placedBids = [];

        var data = snapshot.data() as Map<String, dynamic>? ?? {};
        if (data.containsKey('placedBids')) {
          placedBids = List.from(data['placedBids']);
        }
        // print("I am printinf provider id : $providerId ________________________________");
        int existingBidIndex = placedBids.indexWhere(
          (bid) => bid['providerId'] == providerId,
        );

        if (existingBidIndex != -1) {
          placedBids[existingBidIndex] = newBid;
        } else {
          placedBids.add(newBid);
        }

        // Update junk request with new bid
        await junkRequestRef
            .set({"placedBids": placedBids}, SetOptions(merge: true));

        // ✅ Save bid in provider's document
        DocumentReference appliedBidRef = FirebaseFirestore.instance
            .collection("providers")
            .doc(providerId)
            .collection("appliedBids")
            .doc(junkRequestId);

        await appliedBidRef.set(newBid, SetOptions(merge: true));

        MySnackBar.showSuccess(
          title: "Success",
          message: existingBidIndex != -1
              ? "Your bid has been updated successfully."
              : "Your bid has been placed successfully.",
        );

        Get.back();
      } else {
        MySnackBar.showError(
          title: "Error",
          message: "The junk request does not exist.",
        );
        return;
      }

      MySnackBar.showSuccess(
          title: 'Success', message: 'Bid placed successfully.');

      if (origin == "home") {
        Get.delete<NavigationMenuController>();
        Get.offNamed(AppRouter.navigation);
      } else {
        Get.delete<NavigationMenuController>();
        Get.to(() => NavigationMenu(selectedIndex: 1));
      }

      // Show confirmation bottom sheet
      // showBidPlacedBottomSheet(context);
    } catch (e, stack) {
      MySnackBar.showError(
        title: "Error",
        message: "Failed to place the bid. Please try again.",
      );
      print("Error placing bid: $e ----- STACKTRACE $stack");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> placeSkipBid(
      BuildContext context, String skipRequestId, String origin) async {
    try {
      final dashboardController = Get.find<DashboardController>();

      if (dashboardController.providerModel.value == null) {
        MySnackBar.showError(
          title: "Error",
          message: "Provider data not found!",
        );

        return;
      }

      String bidAmount = bidAmountController.text.trim();
      // String notes = notesController.text.trim();

      if (bidAmount.isEmpty) {
        MySnackBar.showWarning(
          title: "Error",
          message: "Bid amount cannot be empty!",
        );
        return;
      }
      if (bidAmount.length > 10) {
        MySnackBar.showWarning(
          title: "Error",
          message: "Bid amount cannot exceed 10 digits.",
        );
        return;
      }

      DocumentReference junkRequestRef = FirebaseFirestore.instance
          .collection("skipRequests")
          .doc(skipRequestId);

      DocumentSnapshot snapshot = await junkRequestRef.get();

      String oppositeUserId = snapshot.get('userId');
      print('oppositeUserId ----------- $oppositeUserId');
      await currentUserController.fetchUserById(oppositeUserId);

      final oppData = currentUserController.userModel.value;

      if (oppData?.fcmTokens != null && oppData!.fcmTokens!.isNotEmpty) {
        if (oppData.isPushNotification == true) {
          for (var token in oppData.fcmTokens ?? []) {
            await notificationController.sendPushNotification(
              token: token,
              title: 'New Bid Placed on Skip Request',
              body: 'You have a new bid on your skip request from a company.',
              senderId:
                  currentUserController.providerModel.value?.authInfo?.userId,
              receiverId: [oppositeUserId],
              sentBy: 'provider',
              saveToFirestore: false,
            );
          }

          final userEmail = oppData.authInfo?.email;
          if (userEmail != null && userEmail.isNotEmpty) {
            String formattedTimestamp = AppUtils.formattedCreatedAt();
            await EmailService.sendQuotePlacedEmail(
              targetEmails: [userEmail],
              jobType: "Skip Hire",
              jobTitle: snapshot.get('skipSize') ?? 'Skip Request',
              quoteAmount: bidAmount,
              quotePlacedOn: formattedTimestamp,
              // wasteType: snapshot.get('junkType') ?? 'Skip Request',
            );
          }
          // Save notification once after sending to all tokens
          await notificationController.saveNotificationData(
            senderId:
                currentUserController.providerModel.value?.authInfo?.userId,
            receiverId: [oppositeUserId],
            title: 'New Bid Placed on Skip Request',
            body: 'You have a new bid on your skip request from a company.',
            sentBy: 'provider',
          );
        } else {
          final docRef =
              FirebaseFirestore.instance.collection('notifications').doc();

          await docRef.set({
            'id': docRef.id,
            'senderId':
                currentUserController.providerModel.value?.authInfo?.userId,
            'receiverId': [oppositeUserId],
            'title': 'New Bid Placed on Skip Request',
            'message':
                'You have a new bid on your skip request from a company.',
            'createdAt': DateTime.now().toIso8601String(),
            'sentBy': 'provider',
          });
          print("------Notification saved successfully!");
        }
      } else {
        print("-------- Notification condition not met");
      }

      // Provider Info

      var providerModel = dashboardController.providerModel.value;

      String providerId = providerModel?.authInfo?.userId ?? "";
      String companyName = providerModel?.businessInfo?.companyName ?? "";
      String companyLogo = providerModel?.businessInfo?.companyLogo ?? "";
      double ratings = _calculateAverageRating(providerModel?.reviews ?? []);
      double totalRatings = providerModel?.reviews?.length.toDouble() ?? 0.0;

      final String formatedTimeStamp = AppUtils.formattedCreatedAt();

      Map<String, dynamic> newBid = {
        "bidAmount": bidAmount,
        "bidStatus": "Pending",
        "companyName": companyName,
        "companyLogo": companyLogo,
        "providerId": providerId,
        // "notes": notes,
        "skipRequestId":
            skipRequestId, // Add junk request ID for provider tracking
        "timestamp": formatedTimeStamp,
        "ratings": ratings,
        "compliments": totalRatings,
      };

      if (snapshot.exists) {
        List<dynamic> placedBids = [];

        var data = snapshot.data() as Map<String, dynamic>? ?? {};
        if (data.containsKey('placedBids')) {
          placedBids = List.from(data['placedBids']);
        }

        int existingBidIndex = placedBids.indexWhere(
          (bid) => bid['providerId'] == providerId,
        );

        if (existingBidIndex != -1) {
          placedBids[existingBidIndex] = newBid;
        } else {
          placedBids.add(newBid);
        }

        // Update junk request with new bid
        await junkRequestRef
            .set({"placedBids": placedBids}, SetOptions(merge: true));

        // ✅ Save bid in provider's document
        DocumentReference providerRef = FirebaseFirestore.instance
            .collection("providers")
            .doc(providerId)
            .collection("appliedSkipBids")
            .doc(skipRequestId);

        await providerRef.set(newBid, SetOptions(merge: true));

        MySnackBar.showSuccess(
          title: "Success",
          message: existingBidIndex != -1
              ? "Your bid has been updated successfully."
              : "Your bid has been placed successfully.",
        );
        Get.back();
      } else {
        MySnackBar.showError(
          title: "Error",
          message: "The junk request does not exist.",
        );
        return;
      }

      MySnackBar.showSuccess(
          title: 'Success', message: 'Bid placed successfully.');

      if (origin == "home") {
        Get.back();
      } else {
        Get.delete<NavigationMenuController>();
        Get.to(() => NavigationMenu(selectedIndex: 1));
      }

      Get.to(() => NavigationMenu(selectedIndex: 1));
    } catch (e) {
      MySnackBar.showError(
        title: "Error",
        message: "Failed to place the bid. Please try again.",
      );
      print("Error placing bid: $e");
    }
  }

  @override
  void onClose() {
    bidAmountController.dispose();
    super.onClose();
  }
}
