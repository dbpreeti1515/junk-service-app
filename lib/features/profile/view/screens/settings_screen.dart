import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/repositories/auth_repository.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {
            Get.toNamed(AppRouter.profile);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.teal.withOpacity(0.1),
                      child: SvgPicture.asset(
                        AppImages.companyLogo,
                        height: 60,
                        width: 60,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.edit,
                          size: 16,
                          color: AppColor.mainColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "SkipRight Hire",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              ..._buildSettingsList(context, isSmallScreen),

              // Logout Button
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () async{
                  await AuthRepository().logout();
                  // Handle logout
                   Get.offNamed(AppRouter.signIn);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColor.mainColor,
                  side: const BorderSide(color: AppColor.mainColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                ),
                icon: const Icon(Icons.logout),
                label: Text(
                  "Logout",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSettingsList(BuildContext context, bool isSmallScreen) {
    final List<Map<String, dynamic>> settingsSections = [
      {
        "title": null,
        "items": [
          {
            "iconPath": AppImages.personalInfoIcon,
            "label": "Personal Information",
            "route": AppRouter.personalInfo
          },
          {
            "iconPath": AppImages.businessIcon,
            "label": "Business Information",
            "route": AppRouter.update_business_details
          },
          {
            "iconPath": AppImages.myServiceIcon,
            "label": "My Services",
            "route": AppRouter.update_services_screen
          },
          {
            "iconPath": AppImages.bankIcon,
            "label": "Bank Details",
            "route": AppRouter.bankDetails
          },
          {
            "iconPath": AppImages.businessIcon,
            "label": "Transaction History",
            "route": AppRouter.transactionhistory
          },
          {
            "iconPath": AppImages.notificationIcon,
            "label": "Notifications",
            "route": AppRouter.notifyManagement
          },
          {
            "iconPath": AppImages.ratingIcon,
            "label": "My Ratings & Reviews",
            "route": AppRouter.rating
          },
          {
            "iconPath": AppImages.jobsIcon,
            "label": "My Jobs",
            "route": AppRouter.update_services_screen
          },
        ],
      },
      {
        "title": "Support",
        "items": [
          {
            "iconPath": AppImages.contactIcon,
            "label": "Contact Us",
            "route": AppRouter.contactUs
          },
          {
            "iconPath": AppImages.feedbackIcon,
            "label": "Give us feedback",
            "route": AppRouter.feedback
          },
        ],
      },
      {
        "title": "Legal",
        "items": [
          {
            "iconPath": AppImages.privacyPIcon,
            "label": "Privacy Policy",
            "route": {
              "title": "Privacy Policy",
              "filePath": "assets/html/privacy_policy.html",
            }
          },
          {
            "iconPath": AppImages.tAndCIcon,
            "label": "Terms of Service",
            "route": {
              "title": "Terms and Conditions",
              "filePath": "assets/html/terms_and_conditions.html",
            }
          },
          {
            "iconPath": AppImages.faqIcon,
            "label": "FAQs",
            "route": {
              "title": "FAQs",
              "filePath": "assets/html/faq.html",
            }
          },
        ],
      },
    ];

    return settingsSections.expand((section) {
      final sectionTitle = section["title"] as String?;
      final items = section["items"] as List<Map<String, dynamic>>;

      return [
        if (sectionTitle != null) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                sectionTitle,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
        ...items.map((item) => _buildSettingsItem(
              iconPath: item["iconPath"] as String,
              label: item["label"] as String,
              route: item["route"],
            )),
        const SizedBox(height: 8),
      ];
    }).toList();
  }

  Widget _buildSettingsItem({
    required String iconPath,
    required String label,
    required dynamic route,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300, // Outer line color
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: SvgPicture.asset(iconPath),
        title: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          if (route is String) {
            // Navigate using the named route
            Get.toNamed(route);
          } else if (route is Map) {
            // Navigate to PrivacyPolicy route with parameters
            Get.toNamed(
              AppRouter.privacyPolicy,
              parameters: {
                'title': route['title'],
                'filePath': route['filePath'],
              },
            );
          }
        },
      ),
    );
  }
}
