import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/bottom_sheets/custom_bottom_sheet.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/constants/app_colors.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;

  bool _isEditingName = false;
  bool _isEditingEmail = false;
  bool _isEditingPhone = false;

  final List<Map<String, String>> junkServices = [
    {'title': 'Junk Removal', 'icon': 'assets/icons/vehicle.svg'},
    {'title': 'Commercial Junk', 'icon': 'assets/icons/commercial.svg'},
    {'title': 'House Clearance', 'icon': 'assets/icons/house.svg'},
    {'title': 'Shed Removal', 'icon': 'assets/icons/shed.svg'},
    {'title': 'Single Item', 'icon': 'assets/icons/item.svg'},
    {'title': 'Kitchen Removal', 'icon': 'assets/icons/kitchen.svg'},
    {'title': 'Garden Waste', 'icon': 'assets/icons/garden.svg'},
    {'title': 'Attic Clearance', 'icon': 'assets/icons/attic.svg'},
    {'title': 'Shed Clearout', 'icon': 'assets/icons/shed.svg'},
  ];
  late CurrentUserController curUserController;
  late String initialName = '';
    late var data ;
  late String initialContact = '';
  late String initialEmail = '';
  @override
  void initState() {
    super.initState();
    curUserController = Get.find();
      data = curUserController.providerModel.value?.authInfo ?? null;

    _nameController = TextEditingController(text: data?.name ?? "SkipRight");
    _emailController = TextEditingController(text: data?.email ?? "skipright@gmail.com");
    _phoneController = TextEditingController(text: data?.contact ?? "+353 86 234 5678");

    initialName = _nameController.text;
    initialEmail = _emailController.text;
    initialContact = _phoneController.text;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Personal Details",
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name Field
              _buildEditableField(
                title: "Name",
                initialText: initialName,
                controller: _nameController,
                isEditing: _isEditingName,
                onEditTap: () =>
                    setState(() => _isEditingName = !_isEditingName),
              ),
              SizedBox(height: height * 0.02),

              // Contact Number Field
              _buildEditableField(
                title: "Contact Number",
                initialText: initialContact,
                controller: _phoneController,
                isEditing: _isEditingPhone,
                  keyboardType: TextInputType.phone,
                  onEditTap: () =>
                      setState(() => _isEditingPhone = !_isEditingPhone),
                trailingWidget: _isEditingPhone
                    ? GestureDetector(
                        onTap: () => _showPhoneNumberVerification(context),
                        child: Text(
                          "Verify with OTP",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColor.mainColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    : null,
              ),
              SizedBox(height: height * 0.02),

              // Email Field
              _buildEditableField(
                title: "Email Id",
                initialText: initialEmail,
                controller: _emailController,
                isEditing: _isEditingEmail,
                onEditTap: () =>
                    setState(() => _isEditingEmail = !_isEditingEmail),
              ),
              SizedBox(height: height * 0.03),

              // Save Changes Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _saveChanges(context);
                    // showModalBottomSheet(
                    //   context: context,
                    //   builder: (context) => CustomBottomSheet(
                    //     title: 'Details Updated Successfully!',
                    //     autoClose: true,
                    //   ),
                    // );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.mainColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Save Changes",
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
        ),
      ),
    );
  }

  Widget _buildEditableField({
    required String title,
    required TextEditingController controller,
    required bool isEditing,
    required VoidCallback onEditTap,
    required String initialText,
    Widget? trailingWidget,
    TextInputType? keyboardType
  }) {
   // var controller2 =  TextEditingController(text: initialText);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$title :",
          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller:  controller,
                readOnly: !isEditing,
                keyboardType: keyboardType ?? TextInputType.text,
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColor.mainColor),
                  ),
                  suffixIcon: GestureDetector(
                    onTap: onEditTap,
                    child: Icon(
                      isEditing ? Icons.cancel_outlined : Icons.edit,
                      color: isEditing ? AppColor.mainColor : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
            // if (trailingWidget != null) ...[
            //   const SizedBox(width: 8),
            //   trailingWidget,
            // ],
          ],
        ),
        const SizedBox(height: 8,),
        Align(
          alignment: Alignment.topRight,
          child: trailingWidget != null
              ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: 8),
              trailingWidget!,
            ],
          )
              : SizedBox.shrink(), // Empty widget if `trailingWidget` is null
        )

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

  void _saveChanges(BuildContext context) {
    setState(() {
      _isEditingName = false;
      _isEditingEmail = false;
      _isEditingPhone = false;
      MySnackBar.showSuccess(title: "Changes Saved");
      Navigator.pop(context);
    });
    // Logic to save data
  }
}
