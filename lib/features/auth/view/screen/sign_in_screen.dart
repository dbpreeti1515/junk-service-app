import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/controller/sign_in_controller.dart';
import 'package:junk_removal_provider/features/auth/view/screen/sign_up_screen.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
import 'package:junk_removal_provider/utils/constants/app_images.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import 'package:junk_removal_provider/utils/constants/app_text.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import 'package:junk_removal_provider/utils/validators/validators.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../widgets/auth_button.dart';
import '../widgets/custom_text_input.dart';
import '../widgets/password_input.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final SignInController signInController = Get.put(SignInController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Form(
                    key: signInController.signInFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: AppSizer.vertical15),
                        Image.asset(AppImages.logo, height: 220),
                        SizedBox(height: AppSizer.vertical10),
                        MyTextPoppins(
                          text: AppText.loginTitle,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                        SizedBox(height: AppSizer.vertical5),
                        MyTextPoppins(
                          text: "Sign In as Provider",
                          color: AppColor.grey,
                        ),
                        const SizedBox(height: 20),
                        CustomTextInput(
                          hintText: 'Email Address',
                          svgPath: AppImages.eContactIcon,
                          controller: signInController.emailController,
                          validator: Validator.validateEmail,
                          isEmail: true,
                        ),
                        PasswordInput(
                          hintText: 'Password',
                          controller: signInController.passwordController,
                          validator: Validator.validatePassword,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Get.toNamed(AppRouter.emailOtp);
                            },
                            child: MyTextRoboto(
                              text: AppText.forgotPassword,
                              color: AppColor.black,
                            ),
                          ),
                        ),
                        AuthButton(
                          text: AppText.loginTitle,
                          onPressed: () => signInController.signIn(context),
                        ),
                        SizedBox(height: AppSizer.height * 0.01),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MyTextRoboto(text: "New Here?"),
                            TextButton(
                                onPressed: () {
                                  Get.offNamed(AppRouter.signUp);
                                },
                                child: MyTextPoppins(
                                  text: AppText.signupTitle,
                                  color: AppColor.mainColor,
                                )),
                          ],
                        ),
                        SizedBox(height: AppSizer.vertical5),
                        if (Platform.isIOS)
                          signInController.isAppleSigningIn.value
                              ? const CircularProgressIndicator(
                                  color: AppColor.mainColor,
                                )
                              : SignInWithAppleButton(
                                  onPressed: () {
                                    signInController.signInWithApple(context);
                                  },
                                  style: SignInWithAppleButtonStyle.whiteOutlined,
                                ),
                        SizedBox(height: AppSizer.vertical5),
                        signInController.isGoogleSigningIn.value
                            ? const CircularProgressIndicator(
                                color: AppColor.mainColor,
                              )
                            : GoogleSignInButton(
                                onPressed: () {
                                  signInController.signInWithGoogle(context);
                                },
                              ),
                      ],
                    )),
              ),
            ),
          ),
        ),
        Obx(() => signInController.isSignIn.value
            ? Container(
                width: AppSizer.width,
                height: AppSizer.height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.mainColor,
                  ),
                ),
              )
            : const SizedBox()),
      ],
    );
  }
}
