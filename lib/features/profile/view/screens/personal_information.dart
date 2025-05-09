import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/validators/validators.dart';
import '../../controller/personal_info_controller.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {

  final CurrentUserController controller = Get.find();
  final PersonalInfoController _personalInfoController = Get.put(PersonalInfoController());
  final GlobalKey<FormState> _formKey = GlobalKey();


  @override
  void initState() {
    super.initState();
    _personalInfoController.nameController.text = controller.providerModel.value?.authInfo?.name ?? 'User';
    _personalInfoController.emailController.text = controller.providerModel.value?.authInfo?.email ?? 'Not Available';
    _personalInfoController.phoneController.text = controller.providerModel.value?.authInfo?.contact ?? 'Not Available';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(
        title: "Personal Details",
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05, vertical: height * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name Field
                  _buildEditableField(
                    title: "Name",
                    controller: _personalInfoController.nameController,
                    validator: Validator.nullValidator,
                    isEditing: _personalInfoController.isEditingName.value,
                    isEditable: true,
                    isNumber: false,
                    onEditTap: () => setState(() {
                      _personalInfoController.isEditingName.value = !_personalInfoController.isEditingName.value;
                    }),
                  ),
                  SizedBox(height: height * 0.02),

                  // Contact Number Field
                  _buildEditableField(
                    title: "Contact Number",
                    controller: _personalInfoController.phoneController,
                    isEditable: true,
                    isNumber: true,
                    validator: Validator.validateContactNo,
                    isEditing: _personalInfoController.isEditingPhone.value,
                    onEditTap: () => setState(() {
                      _personalInfoController.isEditingPhone.value = !_personalInfoController.isEditingPhone.value;
                    }),
                    // trailingWidget: _personalInfoController.isEditingPhone.value
                    //     ? GestureDetector(
                    //   onTap: () => _showPhoneNumberVerification(context),
                    //   child: Text(
                    //     "Verify with OTP",
                    //     style: GoogleFonts.poppins(
                    //       fontSize: 12,
                    //       color: AppColor.mainColor,
                    //       fontWeight: FontWeight.w500,
                    //     ),
                    //   ),
                    // )
                    //     : null,
                  ),
                  SizedBox(height: height * 0.02),

                  // Email Field
                  _buildEditableField(
                    title: "Email Id",
                    controller: _personalInfoController.emailController,
                    isEditable: false,
                    isNumber: false,
                    validator: Validator.validateEmail,
                    isEditing: _personalInfoController.isEditingEmail.value,
                    onEditTap: () => setState(() {
                      _personalInfoController.isEditingEmail.value = !_personalInfoController.isEditingEmail.value;
                    }),
                  ),
                  SizedBox(height: height * 0.02),

                  // Save Changes Button
                  Obx(()=> SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (){
                        if(_formKey.currentState!.validate()){
                          _personalInfoController.saveChanges();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.mainColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: _personalInfoController.isLoading1 == RxBool(true)
                          ? SizedBox(
                          height: height * 0.02,
                          width: height * 0.02,
                          child: CircularProgressIndicator(color: AppColor.white,))
                          : Text(
                        "Save Changes",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),),
                ],
              ),
            )
        ),
      ),
    );
  }

  Widget _buildEditableField({
    required String title,
    required TextEditingController controller,
    required bool isEditing,
    required VoidCallback onEditTap,
    required String? Function(String?)? validator,
    required bool isEditable,
    required bool isNumber,
    Widget? trailingWidget,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "$title :",
              style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            isEditable ? GestureDetector(
              onTap: onEditTap,
              child: !isEditing ? SvgPicture.asset(AppImages.editIcon) : Text("Done"),
            ) : SizedBox(),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: !isEditing,
          validator: validator,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            contentPadding:
            EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:  BorderSide(color: AppColor.containerGreyBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColor.mainColor),
            ),
            focusColor: AppColor.mainColor,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (trailingWidget != null)
              trailingWidget,
          ],
        ),

      ],
    );
  }

  void _showPhoneNumberVerification(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildOtpBottomSheet(context),
    );
  }

  Widget _buildOtpBottomSheet(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.05),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Verify Your Contact Number",
            style:
            GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            "Enter the 4-digit code sent to your contact number to verify your account.",
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (index) {
              return SizedBox(
                width: 50,
                height: 50,
                child: TextFormField(
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  decoration: InputDecoration(
                    counterText: "",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(
                    context); // Dismiss bottom sheet after verification
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.mainColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Verify",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}