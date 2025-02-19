import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/routing/router.dart';
import '../../../../utils/validators/validators.dart';
import '../../controller/sign_up_controller.dart';
import '../widgets/custom_text_input.dart';
import '../widgets/password_input.dart';
import '../widgets/auth_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final SignupController signUpController = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
            child: Form(
              key: signUpController.signUpFormKey,
              autovalidateMode: AutovalidateMode.always,
              child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: AppSizer.vertical30),
                      Text(
                        AppText.signupTitle,
                        style: GoogleFonts.poppins(
                          fontSize: AppSizer.fontSize24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: AppSizer.vertical5),
                      Text(
                        AppText.signupSubtitle,
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                      CustomTextInput(
                        hintText: 'Name',
                        svgPath: AppImages.nameIcon,
                        controller: signUpController.nameController,
                        validator: Validator.nullValidator,
                      ),
                      CustomTextInput(
                        hintText: 'Email Address',
                        svgPath: AppImages.emailIcon,
                        controller: signUpController.emailController,
                        isEmail: true,
                        validator: Validator.validateEmail,
                      ),
                      CustomTextInput(
                        hintText: 'Contact Number',
                        svgPath: AppImages.contactIcon,
                        controller: signUpController.phoneController,
                        isNumeric: true,
                        validator: Validator.validateContactNo,
                      ),
                      PasswordInput(
                        hintText: 'Password',
                        controller: signUpController.passwordController,
                        validator: Validator.validatePassword,
                      ),
                      PasswordInput(
                        hintText: 'Confirm Password',
                        controller: signUpController.confirmPasswordController,
                        validator: (value) => Validator.validateConfirmPassword(
                          value: value,
                          valController:
                              signUpController.passwordController.text,
                        ),
                      ),
                      SizedBox(height: AppSizer.vertical10),
                      signUpController.isSigningUp.value
                          ? const CircularProgressIndicator(
                              color: AppColor.mainColor,
                            )
                          : AuthButton(
                              text: AppText.signupTitle,
                              onPressed: () => signUpController.signUp(context),
                            ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already a member?"),
                          TextButton(
                              onPressed: () => Get.offNamed(AppRouter.signIn),
                              child: MyTextPoppins(
                                text: "Sign In",
                                color: AppColor.mainColor,
                              )),
                        ],
                      ),
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              thickness: 1,
                              color: Colors.grey,
                            ),
                          ),
                          Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10.0),
                              child: MyTextPoppins(
                                text: "or",
                                color: AppColor.grey,
                              )),
                          const Expanded(
                            child: Divider(
                              thickness: 1,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizer.vertical10),
                      signUpController.isGoogleSigningIn.value
                          ? const CircularProgressIndicator(
                              color: AppColor.mainColor,
                            )
                          : GoogleSignInButton(
                              onPressed: () {
                                signUpController.signInWithGoogle(context);
                              },
                            ),
                      SizedBox(height: AppSizer.vertical30),
                      // signUpController.isGoogleSigningIn.value
                      //     ? const CircularProgressIndicator(
                      //         color: AppColor.mainColor,
                      //       )
                      //     : Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           IconButton(
                      //             icon: SvgPicture.asset(AppImages.googleIcon),
                      //             onPressed: () =>
                      //                 signUpController.signInWithGoogle(context),
                      //           ),
                      //           SizedBox(width: 10),
                      //           IconButton(
                      //             icon: SvgPicture.asset(AppImages.facebookIcon),
                      //             onPressed: () {},
                      //           ),
                      //         ],
                      //       ),
                    ],
                  )),
            ),
          ),
        ),
        Obx(() => signUpController.isSigningUp.value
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

class GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;

  const GoogleSignInButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppImages.googleIcon,
              height: 24,
            ),
            const SizedBox(width: 10),
            const Text(
              'Continue with Google',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
