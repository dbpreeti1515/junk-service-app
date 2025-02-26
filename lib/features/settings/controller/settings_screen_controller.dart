import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../../../controllers/current_user_controller.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/routing/router.dart';
import '../../auth/repositories/auth_repository.dart';
import '../repositories/personal_info_repository.dart';

class SettingsScreenController extends GetxController {
  final AuthRepository authRepository = AuthRepository();
  final PersonalInfoRepository personalInfoRepo = PersonalInfoRepository();
  final CurrentUserController controller = Get.find();

  var isLoading = false.obs;
  var isUpdating = false.obs;

  Future<void> logout(BuildContext context) async {
    isLoading.value = true;
    try {
      context.loaderOverlay.show();
      await authRepository.logout();
      Get.offAllNamed(AppRouter.signIn);
      MySnackBar.showSuccess(
          title: 'Success', message: 'Logged out successfully.');
    } catch (e) {
      print('!!!Error while logging out: $e');
      MySnackBar.showError(title: 'Error', message: e.toString());
    } finally {
      isLoading.value = false;
      context.loaderOverlay.hide();
    }
  }

  Future<void> changeProfilePicture(ImageSource source) async {
    File? imageFile = await personalInfoRepo.pickImage(source);
    Get.back();
    isUpdating.value = true;

    if (imageFile != null) {
      await personalInfoRepo.updateUserProfilePic(imageFile);
      await controller.fetchProviderData();
    }
    isUpdating.value = false;
  }
}
