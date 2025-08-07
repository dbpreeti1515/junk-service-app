import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';

import '../../../controllers/current_user_controller.dart';
import '../../../utils/logging/logger.dart';

class FeedbackRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final CurrentUserController currentUserController = Get.put(CurrentUserController());

  Future<void> submitFeedback(String rating, String review) async {
    User? user = _auth.currentUser;

    if (user != null) {
      String uid = user.uid;
      if (rating == 0 || review.isEmpty) {
        MySnackBar.showWarning(
            title: 'Error',
            message: "Please give rating and write review to submit");
        throw Exception("Rating and feedback cannot be empty.");
      }
      try {
        await _firestore.collection("app_feedback").doc(uid).set({
          'feedback': {
            'rating': rating,
            "review": review,
            "username":
                currentUserController.providerModel.value?.authInfo?.name,
            "userId": user.uid,
            "timestamp": FieldValue.serverTimestamp(),
          },
        });
        TLoggerHelper.debug('-----Feedback Submitted----');
      } catch (e) {
        TLoggerHelper.error('Feedback Submission Error', e);
        throw Exception("Failed to submit feedback: $e");
      }
    }
  }
}
