import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/bottom_sheets/custom_bottom_sheet.dart';
import '../../../../utils/constants/app_colors.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  final TextEditingController _nameController =
      TextEditingController(text: "SkipRight");
  final TextEditingController _emailController =
      TextEditingController(text: "skipright@gmail.com");
  final TextEditingController _phoneController =
      TextEditingController(text: "+353 86 234 5678");

  bool _isEditingName = false;
  bool _isEditingEmail = false;
  bool _isEditingPhone = false;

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
                controller: _nameController,
                isEditing: _isEditingName,
                onEditTap: () =>
                    setState(() => _isEditingName = !_isEditingName),
              ),
              SizedBox(height: height * 0.02),

              // Contact Number Field
              _buildEditableField(
                title: "Contact Number",
                controller: _phoneController,
                isEditing: _isEditingPhone,
                onEditTap: () => _showPhoneNumberVerification(context),
                trailingWidget: !_isEditingPhone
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
                    _saveChanges();
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => CustomBottomSheet(
                        title: 'Details Updated Successfully!',
                        autoClose: true,
                        width : width
                      ),
                    );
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
    Widget? trailingWidget,
  }) {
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
                controller: controller,
                readOnly: !isEditing,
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
                      isEditing ? Icons.done : Icons.edit,
                      color: isEditing ? AppColor.mainColor : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
            if (trailingWidget != null) ...[
              const SizedBox(width: 8),
              trailingWidget,
            ],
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

  void _saveChanges() {
    setState(() {
      _isEditingName = false;
      _isEditingEmail = false;
      _isEditingPhone = false;
    });
    // Logic to save data
  }
}
