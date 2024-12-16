import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/controller/email_otp_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_images.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import 'package:junk_removal_provider/utils/constants/app_text.dart';
import 'package:junk_removal_provider/utils/validators/validators.dart';
import '../widgets/auth_button.dart';
import '../widgets/custom_text_input.dart';

class EmailOtpScreen extends StatelessWidget {
  EmailOtpScreen({super.key});

  final EmailOtpController resetPasswordController = Get.put(EmailOtpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '', showBackButton: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: AppSizer.vertical30),
              MyTextPoppins(
                text: AppText.emailTitle,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
              SizedBox(height: AppSizer.vertical5),
              MyTextPoppins(
                text: AppText.emailSubTitle,
              ),
              SizedBox(height: 50),
              Form(
                key: resetPasswordController.emailFormKey,
                child: CustomTextInput(
                  hintText: 'Email address',
                  svgPath: AppImages.eContactIcon,
                  isEmail: true,
                  controller: resetPasswordController.emailController,
                  validator: Validator.validateEmail,
                ),
              ),
              SizedBox(height: 50),
              Obx(() => resetPasswordController.isLoading.value
                  ? const CircularProgressIndicator()
                  : AuthButton(
                text: "Submit",
                onPressed: () {
                  if(resetPasswordController.emailFormKey.currentState!.validate()){
                    resetPasswordController.resetPassword();
                  }
                }
              )),
            ],
          ),
        ),
      ),
    );
  }
}
