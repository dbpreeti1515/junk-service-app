import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/controller/sign_in_controller.dart'; 


class SignInBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignInController>(
          () => SignInController(),
    );
  }
}
