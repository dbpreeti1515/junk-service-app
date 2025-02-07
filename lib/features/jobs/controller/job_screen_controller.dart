import 'package:get/get.dart';

class JobScreenController extends GetxController {
  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }
}
