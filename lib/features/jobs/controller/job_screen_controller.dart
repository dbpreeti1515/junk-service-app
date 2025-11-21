import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/data/notification/controller/notification_controller.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';

import '../../../controllers/current_user_controller.dart';

class JobScreenController extends GetxController {

  final NotificationController notificationController = Get.put(NotificationController());
  final CurrentUserController currentUserController =   Get.find();

  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  Future<void> markJobAsCompleted(String junkRequestId) async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      DocumentReference junkRequestRef =  FirebaseFirestore.instance
          .collection('junk_requests')
          .doc(junkRequestId);

      junkRequestRef
          .update({
        'markedCompleted': FieldValue.arrayUnion([uid])
      });


      DocumentSnapshot snapshot = await junkRequestRef.get();

      String oppositeUserId = snapshot.get('userId');

      print('oppositeUserId ----------- $oppositeUserId');
      await currentUserController.fetchUserById(oppositeUserId);
      final oppData = currentUserController.userModel.value;

      var userName = currentUserController.providerModel.value?.authInfo?.name ?? 'Provider';
      var junkType = snapshot.get('junkType');

      print("------ OPP FCM TOKEN ${oppData?.fcmTokens}");

      if (oppData?.fcmTokens != null && oppData!.fcmTokens!.isNotEmpty) {
        print("****** Notification condition met, sending notification ******");
        for (var token in oppData.fcmTokens ?? []) {
          await notificationController.sendPushNotification(
            token: token,
            title: 'Job Completed Marked.',
            body: 'Job has been marked as completed by $userName on your $junkType.',
            senderId: currentUserController.providerModel.value?.authInfo?.userId,
            receiverId: [oppositeUserId],
            sentBy: 'provider',
          );
        }
      } else {
        print("-------- Notification condition not met");
      }

      MySnackBar.showSuccess(
          title: "Success", message: "Job marked as completed successfully!");

    } catch (e) {
      MySnackBar.showSuccess(
          title: "Error", message: "Something went wrong, please try again!");
    } finally {
      isLoading.value = false;
    }
  }
}
