import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/components/bottom_sheets/custom_bottom_sheet.dart';
import '../repositories/feedback_repository.dart';

class FeedbackController extends GetxController {
  var selectedRating = 0.obs;
  var feedbackText = ''.obs;
  final FeedbackRepository _feedbackRepo = FeedbackRepository();

  void setRating(int rating) {
    selectedRating.value = rating;
  }

  void setFeedback(String text) {
    feedbackText.value = text;
  }

  Future<void> submitFeedback(BuildContext context) async {
    try {
      await _feedbackRepo.submitFeedback(
          selectedRating.value.toString(), feedbackText.value);
      showModalBottomSheet(
        context: context,
        builder: (context) => CustomBottomSheet(
          title: "Thank You for your Feedback!!",
          subtitle:
              "We appreciate you taking the time to share your thoughts about our app. Your feedback helps us improve the experience for everyone. If you have any further suggestions, feel free to reach out!",
          autoClose: true,
          autoCloseDuration: 3,
          height: MediaQuery.of(context).size.height * 0.25,
        ),
      ).then((value) {
        Get.back();
      });
    } catch (e) {
      print("empty fields");
    }
  }
}
