import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/validators/validators.dart';
import '../../controller/email_verification_controller.dart';
import '../widgets/auth_button.dart';
import '../widgets/custom_text_input.dart';

class EmailVerificationScreen extends StatelessWidget {
  final EamilVerifactionScreenController controller =
      Get.put(EamilVerifactionScreenController());

  EmailVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            title: '',
            showBackButton: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: AppSizer.vertical30),
                  MyTextPoppins(
                    text: "Email Verification",
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                  SizedBox(height: AppSizer.vertical5),
                  MyTextPoppins(
                    text:
                        "Please check your email for the verification link.\nClick on the link to verify your email address.",
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.07),
                  CustomTextInput(
                    controller: controller.emailController,
                    hintText: 'Enter Email address',
                    validator: Validator.validateEmail,
                    svgPath: AppImages.eContactIcon,
                  ),
                  SizedBox(height: 50),
                  AuthButton(
                    text: 'Resend',
                    onPressed: () {
                      controller.resendEmailVerification();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        Obx(() => controller.isLoading.value
            ? Container(
                width: width,
                height: height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.mainColor,
                    // strokeWidth: width * 0.0025,
                  ),
                ),
              )
            : const SizedBox()),
      ],
    );
  }
}
