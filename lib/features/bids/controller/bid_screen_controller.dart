import 'package:get/get.dart';

class BidScreenController extends GetxController {
  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;

  // var notesVisibilityMap = <int, bool>{}.obs;
  RxMap<int, bool> notesVisibilityMap = <int, bool>{}.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }
}
