import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/controller/sign_up_controller.dart';


class SignUpScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(
          () => SignupController(),
    );
  }
}
