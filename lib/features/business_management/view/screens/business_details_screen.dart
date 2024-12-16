import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../../utils/file_picker/upload_options.dart';
import '../widgets/business_hours_section.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _addressLine1Controller = TextEditingController();
  final TextEditingController _addressLine2Controller = TextEditingController();
  final TextEditingController _eircodeController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold( 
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
            _buildTextField(
                'Company Name :', _companyNameController, 'Company Name'),
            _buildUploadLogoSection(),
            _buildTextField(
                'About the company :', _descriptionController, 'Description',
                maxLines: 3),
            _buildTextField(
                'Address Line 1 :', _addressLine1Controller, 'Address Line 1'),
            _buildTextField(
                'Address Line 2 :', _addressLine2Controller, 'Address Line 2'),
            _buildTextField('Eircode :', _eircodeController, 'Eircode'),
            _buildTextField(
                'Phone Number :', _phoneNumberController, 'Phone Number'),
            _buildTextField('Email :', _emailController, 'Email'),
            const SizedBox(height: 10),

            BusinessHoursSection(), // Use the new BusinessHoursSection widget
            const SizedBox(height: 15),
            _buildUploadButton(width),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      String label, TextEditingController controller, String hintText,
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
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: AppColor.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadLogoSection() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Add Logo (Optional)',
                  style: GoogleFonts.poppins(fontSize: 14)),
            ],
          ),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () {
              showUploadOptions(context, (fileName) {
                setState(() {});
              });
            },
            child: Row(
              children: [
                Icon(Icons.add, color: Colors.teal),
                Text('Upload logo',
                    style: GoogleFonts.poppins(color: Colors.teal)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadButton(double width) {
    return Center(
      child: SizedBox(
        width: width * 0.9,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: () {
            // Add document upload functionality here
           Get.toNamed(AppRouter.myServices);
          },
          child: Text(
            'Save',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600, fontSize: 16, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
