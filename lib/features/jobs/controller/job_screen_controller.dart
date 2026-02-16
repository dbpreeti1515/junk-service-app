import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/data/notification/controller/notification_controller.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';

import '../../../controllers/current_user_controller.dart';
import '../../auth/model/provider_model.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';

class JobScreenController extends GetxController {
  final NotificationController notificationController =
      Get.put(NotificationController());
  final CurrentUserController currentUserController = Get.find();

  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;
  var isJunkRemovalLoading = false.obs;
  var isSkipLoading = false.obs;

  // Reactive lists to store accepted jobs
  RxList<MyJobsModel> acceptedJunkRemovalJobs = <MyJobsModel>[].obs;
  RxList<SkipModelClass> acceptedSkipJobs = <SkipModelClass>[].obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  /// Fetch accepted junk removal jobs for the logged-in provider
  Future<void> fetchAcceptedJunkRemovalJobs(String providerId) async {
    try {
      isJunkRemovalLoading.value = true;

      var snapshot =
          await FirebaseFirestore.instance.collection('junk_requests').get();

      List<MyJobsModel> junkRequests = snapshot.docs
          .map((doc) {
            final Map<String, dynamic>? data =
                doc.data() as Map<String, dynamic>?;
            if (data == null) return null;
            return MyJobsModel.fromJson(data);
          })
          .whereType<MyJobsModel>()
          .toList();

      // ✅ Filter only accepted bids where the logged-in provider is assigned
      List<MyJobsModel> acceptedBids = junkRequests.where((junkRequest) {
        if (junkRequest.acceptedBid != null) {
          String? acceptedProviderId = junkRequest.acceptedBid!.providerId;
          bool isStatusCompleted =
              junkRequest.status?.toLowerCase() == 'completed';
          return acceptedProviderId == providerId && !isStatusCompleted;
        }
        return false;
      }).toList();

      acceptedJunkRemovalJobs.value = acceptedBids;
    } catch (e, s) {
      print('Error fetching accepted junk removal jobs: $e, $s');
      acceptedJunkRemovalJobs.value = [];
    } finally {
      isJunkRemovalLoading.value = false;
    }
  }

  /// Fetch accepted skip jobs for the logged-in provider
  Future<void> fetchAcceptedSkipJobs(String providerId) async {
    try {
      isSkipLoading.value = true;

      var snapshot =
          await FirebaseFirestore.instance.collection('skipRequests').get();

      List<SkipModelClass> skipRequests = snapshot.docs
          .map((doc) {
            final Map<String, dynamic>? data =
                doc.data() as Map<String, dynamic>?;
            if (data == null) return null;
            return SkipModelClass.fromJson(data, doc.id);
          })
          .whereType<SkipModelClass>()
          .toList();

      // ✅ Filter only accepted bids where the logged-in provider is assigned
      List<SkipModelClass> acceptedBids = skipRequests.where((skipRequest) {
        if (skipRequest.acceptedBid != null) {
          var acceptedProviderId = skipRequest.acceptedBid!.providerId;
          bool isStatusCompleted =
              skipRequest.status?.toLowerCase() == 'completed';
          return acceptedProviderId == providerId && !isStatusCompleted;
        }
        return false;
      }).toList();

      acceptedSkipJobs.value = acceptedBids;
    } catch (e) {
      print('Error fetching accepted skip jobs: $e');
      acceptedSkipJobs.value = [];
    } finally {
      isSkipLoading.value = false;
    }
  }

  /// Fetch both accepted junk removal and skip jobs
  Future<void> fetchAllAcceptedJobs(String providerId) async {
    await Future.wait([
      fetchAcceptedJunkRemovalJobs(providerId),
      fetchAcceptedSkipJobs(providerId),
    ]);
  }

  /// Refresh accepted jobs data
  Future<void> refreshAcceptedJobs(String providerId) async {
    await fetchAllAcceptedJobs(providerId);
  }

  Future<void> _updateProviderAcceptedStatus({
    required String providerId,
    required String subCollection,
    required String docId,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection('providers')
        .doc(providerId)
        .collection(subCollection)
        .doc(docId);

    final snapshot = await docRef.get();
    if (!snapshot.exists) return;

    await docRef.update({
      'status': 'completed',
      'bidStatus': 'completed',
    });
  }

  Future<void> markJobAsCompleted(String junkRequestId) async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      DocumentReference junkRequestRef = FirebaseFirestore.instance
          .collection('junk_requests')
          .doc(junkRequestId);

      junkRequestRef.update({
        'markedCompleted': FieldValue.arrayUnion([uid])
      });

      DocumentSnapshot snapshot = await junkRequestRef.get();

      String oppositeUserId = snapshot.get('userId');

      print('oppositeUserId ----------- $oppositeUserId');
      await currentUserController.fetchUserById(oppositeUserId);
      final oppData = currentUserController.userModel.value;

      var userName =
          currentUserController.providerModel.value?.authInfo?.name ??
              'Provider';
      var junkType = snapshot.get('junkType');

      print("------ OPP FCM TOKEN ${oppData?.fcmTokens}");

      if (oppData?.fcmTokens != null && oppData!.fcmTokens!.isNotEmpty) {
        if (oppData.isPushNotification == true) {
          print(
              "****** Notification condition met, sending notification ******");
          for (var token in oppData.fcmTokens ?? []) {
            await notificationController.sendPushNotification(
              token: token,
              title: 'Job Completed Marked.',
              body:
                  'Job has been marked as completed by $userName on your $junkType.',
              senderId:
                  currentUserController.providerModel.value?.authInfo?.userId,
              receiverId: [oppositeUserId],
              sentBy: 'provider',
              saveToFirestore: false,
            );
          }
          // Save notification once after sending to all tokens
          await notificationController.saveNotificationData(
            senderId:
                currentUserController.providerModel.value?.authInfo?.userId,
            receiverId: [oppositeUserId],
            title: 'Job Completed Marked.',
            body:
                'Job has been marked as completed by $userName on your $junkType.',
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
            'title': 'Job Completed Marked.',
            'message':
                'Job has been marked as completed by $userName on your $junkType.',
            'createdAt': DateTime.now().toIso8601String(),
            'sentBy': 'provider',
          });
          print("------Notification saved successfully!");
        }
      } else {
        print("-------- Notification condition not met");
      }

      MySnackBar.showSuccess(
          title: "Success", message: "Job marked as completed successfully!");

      // Refresh jobs after marking as completed
      String providerId = FirebaseAuth.instance.currentUser?.uid ?? '';
      if (providerId.isNotEmpty) {
        await _updateProviderAcceptedStatus(
          providerId: providerId,
          subCollection: 'acceptedBids',
          docId: junkRequestId,
        );
        await fetchAcceptedJunkRemovalJobs(providerId);
      }
    } catch (e) {
      MySnackBar.showSuccess(
          title: "Error", message: "Something went wrong, please try again!");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markSkipJobAsCompleted(String skipRequestId) async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      DocumentReference skipRequestRef = FirebaseFirestore.instance
          .collection('skipRequests')
          .doc(skipRequestId);

      skipRequestRef.update({
        'markedCompleted': FieldValue.arrayUnion([uid])
      });

      DocumentSnapshot snapshot = await skipRequestRef.get();

      String oppositeUserId = snapshot.get('userId');

      print('oppositeUserId ----------- $oppositeUserId');
      await currentUserController.fetchUserById(oppositeUserId);
      final oppData = currentUserController.userModel.value;

      var userName =
          currentUserController.providerModel.value?.authInfo?.name ??
              'Provider';
      var skipType = snapshot.get('skipSize');

      print("------ OPP FCM TOKEN ${oppData?.fcmTokens}");

      if (oppData?.fcmTokens != null && oppData!.fcmTokens!.isNotEmpty) {
        if (oppData.isPushNotification == true) {
          print(
              "****** Notification condition met, sending notification ******");
          for (var token in oppData.fcmTokens ?? []) {
            await notificationController.sendPushNotification(
              token: token,
              title: 'Skip Hire Job Completed Marked.',
              body:
                  'Job has been marked as completed by $userName on your $skipType.',
              senderId:
                  currentUserController.providerModel.value?.authInfo?.userId,
              receiverId: [oppositeUserId],
              sentBy: 'provider',
              saveToFirestore: false,
            );
          }
          // Save notification once after sending to all tokens
          await notificationController.saveNotificationData(
            senderId:
                currentUserController.providerModel.value?.authInfo?.userId,
            receiverId: [oppositeUserId],
            title: 'Job Completed Marked.',
            body:
                'Job has been marked as completed by $userName on your $skipType.',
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
            'title': 'Job Completed Marked.',
            'message':
                'Job has been marked as completed by $userName on your $skipType.',
            'createdAt': DateTime.now().toIso8601String(),
            'sentBy': 'provider',
          });
          print("------Notification saved successfully!");
        }
      } else {
        print("-------- Notification condition not met");
      }
      MySnackBar.showSuccess(
          title: "Success",
          message: "Skip Hire Job marked as completed successfully!");

      // Refresh jobs after marking as completed
      String providerId = FirebaseAuth.instance.currentUser?.uid ?? '';
      if (providerId.isNotEmpty) {
        await _updateProviderAcceptedStatus(
          providerId: providerId,
          subCollection: 'acceptedSkipBids',
          docId: skipRequestId,
        );
        await fetchAcceptedSkipJobs(providerId);
      }
    } catch (e) {
      MySnackBar.showSuccess(
          title: "Error", message: "Something went wrong, please try again!");
    } finally {
      isLoading.value = false;
    }
  }
}
