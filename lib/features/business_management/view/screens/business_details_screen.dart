import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/auth/view/widgets/auth_button.dart';
import 'package:junk_removal_provider/features/business_management/contoller/business_details_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
import '../widgets/business_hours_section.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final BusinessDetailsController _controller =
      Get.put(BusinessDetailsController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            title: 'Business Details',
            showBackButton: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _buildTextField('Company Name :',
                    _controller.companyNameController, 'Company Name', false),
                _buildUploadLogoSection(),
                _buildTextField('About the company :',
                    _controller.descriptionController, 'Description', false,
                    maxLines: 3),
                _buildTextField(
                    'Address:', _controller.addressController, 'Address', false,
                    maxLines: 2),
                _buildTextField('Eircode :', _controller.eircodeController,
                    'Eircode', false),
                _buildTextField('Business Phone Number :',
                    _controller.phoneNumberController, 'Phone Number', true),
                _buildTextField('Business Email :', _controller.emailController,
                    'Email', false),
                const SizedBox(height: 10),
                BusinessHoursSection(),
                const SizedBox(height: 15),
                Obx(() {
                  return AuthButton(
                    text: 'Save Details',
                    onPressed: _controller.isButtonEnabled.value
                        ? () {
                            _controller.saveBusinessDetails();
                          }
                        : null,
                    buttonColor: _controller.isButtonEnabled.value
                        ? AppColor.mainColor
                        : AppColor.greyColor,
                  );
                }),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        Obx(() => _controller.isLoading.value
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

  Widget _buildTextField(String label, TextEditingController controller,
      String hintText, bool? isNumeric,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 14)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            maxLines: maxLines,
            keyboardType:
                isNumeric ?? false ? TextInputType.number : TextInputType.text,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: AppColor.grey),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(color: AppColor.containerGreyBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColor.mainColor),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildUploadButton(double width) {
  //   return Center(
  //     child: SizedBox(
  //       width: width * 0.9,
  //       child: ElevatedButton(
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: AppColor.mainColor,
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(10),
  //             ),
  //             padding: const EdgeInsets.symmetric(vertical: 16),
  //           ),
  //           onPressed: _controller.isLoading.value
  //               ? null
  //               : _controller.saveBusinessDetails,
  //           child: _controller.isLoading.value
  //               ? const CircularProgressIndicator(
  //                   color: AppColor.white,
  //                 )
  //               : MyTextPoppins(
  //                   text: 'Save',
  //                   fontWeight: FontWeight.w600,
  //                   fontSize: 16,
  //                   color: Colors.white)),
  //     ),
  //   );
  // }

  Widget _buildUploadLogoSection() {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add Logo (Optional)',
                style: GoogleFonts.poppins(fontSize: 14)),
            const SizedBox(height: 6),
            _controller.logoFile.value == null
                ? GestureDetector(
                    onTap: () async {
                      await _controller.pickLogoImage();
                    },
                    child: Row(
                      children: [
                        Icon(Icons.add, color: Colors.teal),
                        Text('Upload logo',
                            style: GoogleFonts.poppins(color: Colors.teal)),
                      ],
                    ),
                  )
                : Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                          image: DecorationImage(
                            image: FileImage(_controller.logoFile.value!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _controller.clearLogo,
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      );
    });
  }
}
