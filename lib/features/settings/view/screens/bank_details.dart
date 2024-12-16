import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Bank Details", 
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isSmallScreen ? 16.0 : 24.0,
          vertical: 16.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              context: context,
              title: "Bank Name",
              hintText: "Bank Name",
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context: context,
              title: "Account Holder Name",
              hintText: "Account Holder Name",
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context: context,
              title: "IBAN",
              hintText: "IBAN",
              subtitle:
                  "Your IBAN is your unique international bank account number.",
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context: context,
              title: "BIC/SWIFT Code",
              hintText: "BIC/SWIFT Code",
              subtitle:
                  "Your BIC/SWIFT code identifies your bank for international transactions.",
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context: context,
              title: "Eircode",
              hintText: "Eircode",
              subtitle: "Your Eircode is a postal code used in Ireland.",
            ),
            const SizedBox(height: 24),
            Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle save changes logic here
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
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build a text field with a title and optional subtitle
  Widget _buildTextField({
    required BuildContext context,
    required String title,
    required String hintText,
    String? subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$title :",
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 12,
            ),
          ),
        ],
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.poppins(
              fontSize: 14, 
            ), 
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8), 
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          ),
        ),
      ],
    );
  }
}
