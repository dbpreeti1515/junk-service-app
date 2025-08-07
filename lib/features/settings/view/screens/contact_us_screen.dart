import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';

import '../../../../utils/components/snackbar/my_snackbar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import 'package:url_launcher/url_launcher.dart';
class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  // Function to launch the email app
  Future<void> sendEmail({
    required BuildContext context,
    required String email,
    required String subject,
    required String body,
  }) async {
    String email1 = email;
    final String subject1 = Uri.encodeComponent(subject);
    final String body1 = Uri.encodeComponent(body);
    final Uri emailUri = Uri.parse('mailto:$email1?subject=$subject1&body=$body1');
    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Catch any other errors
      MySnackBar.showError(title: "An error occurred: $e");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Get In Touch",
        showBackButton: true,

      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 6),

            
            MyTextPoppins(
             text:  "We value your feedback, inquiries, and suggestions. Our team is here to assist you.",
              textAlign: TextAlign.center,
                fontSize: AppSizer.fontSize14,
                color: Colors.grey,

            ),

            const SizedBox(height: 50),

            // Vector Illustration
            Image.asset(
              'assets/images/contact_us.png', // Replace with your PNG path
              height: 320,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 50),

            // Email Us Button
            GestureDetector(
              onTap: ()=> sendEmail(
                context: context,
                email: 'info@dclutter.ie',
                subject: 'Help & Support Request',
                body: 'Hello, I need assistance with...',
              ),

              child: Container(
                alignment: Alignment.topLeft,
                decoration: BoxDecoration(
                  color: AppColor.mainColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 30,
                ),
                child: Row( 
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/email_icon.svg', // Replace with your SVG icon path
                      height: 24,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      height: AppSizer.height*0.04,
                      width: 1,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Email us",
                          style: GoogleFonts.poppins(
                            fontSize: AppSizer.fontSize18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "info@dclutter.ie",
                          style: GoogleFonts.poppins(
                            fontSize: AppSizer.fontSize14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
