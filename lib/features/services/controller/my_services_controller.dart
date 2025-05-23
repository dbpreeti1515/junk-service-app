import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../../auth/repositories/provider_repository.dart';

class MyServicesController extends GetxController {
  final ProviderRepository _providerRepository = ProviderRepository();
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  // Selected services for Junk and Skip
  var selectedJunkServices = <String>[].obs;
  var selectedSkipHireServices = <String>[].obs;

  var isLoading = false.obs;
  var isButtonEnabled = false.obs;
  var isUpdateButtonEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Binding
    ever(selectedJunkServices, (_) {
      isButtonEnabled.value = selectedJunkServices.isNotEmpty;
    });

    ever(selectedSkipHireServices, (_) => checkIsUpdateButtonEnabled());
  }

  void checkIsSelected() {
    isButtonEnabled.value = selectedJunkServices.isNotEmpty;
    isButtonEnabled.refresh();
  }

  void checkIsUpdateButtonEnabled() {
    isUpdateButtonEnabled.value = selectedJunkServices.isNotEmpty;
    isUpdateButtonEnabled.refresh();
  }

  // // Toggle selection for Junk Services
  void toggleJunkService(String serviceName) {
    if (selectedJunkServices.contains(serviceName)) {
      selectedJunkServices.remove(serviceName);
    } else {
      selectedJunkServices.add(serviceName);
    }
  }

  // // Toggle selection for Skip Hire Services
  void toggleSkipService(String serviceName) {
    if (selectedSkipHireServices.contains(serviceName)) {
      selectedSkipHireServices.remove(serviceName);
    } else {
      selectedSkipHireServices.add(serviceName);
    }
  }

  // Save selected services to Firestore
  Future<void> saveSelectedServices() async {
    isLoading.value = true;
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      Map<String, dynamic> services = {
        'junkService': selectedJunkServices,
        // 'skipServices': selectedSkipHireServices,
      };

      await _providerRepository.saveServices(uid, services);

      MySnackBar.showSuccess(
          title: 'Success', message: 'Services saved successfully!');

      Get.toNamed(AppRouter.serviceDetails);
    } catch (e) {
      MySnackBar.showError(title: 'Error saving Services details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Save selected services to Firestore
  Future<void> saveSelectedServicesUpdate(BuildContext context) async {
   context.loaderOverlay.show();
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      Map<String, dynamic> services = {
        'junkService': selectedJunkServices,
        // 'skipServices': selectedSkipHireServices,
      };

      await _providerRepository.saveServices(uid, services);

      MySnackBar.showSuccess(title: 'Success', message: 'Services saved successfully!');
      Navigator.pop(context);

      currentUserController.fetchProviderData();
      print('provider data updated');
    } catch (e) {
      MySnackBar.showError(title: 'Error saving Services details: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
