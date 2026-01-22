import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:junk_removal_provider/features/settings/controller/settings_screen_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_list.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/components/bottom_sheets/custom_bottom_sheet.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/routing/router.dart';
import '../../../chat_module/helper/chat_cache_image.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsScreenController controller =
      Get.put(SettingsScreenController());
  final CurrentUserController currentUserController = Get.find();
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isSmallScreen = screenWidth < 600;

    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: CustomAppBar(
          title: "",
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Obx(() {
              var user = currentUserController.providerModel.value;
              return Column(
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: () => showImagePickerBottomSheet(context),
                      child: Stack(
                        children: [
                          Container(
                            width: AppSizer.width * 0.35,
                            height: AppSizer.width * 0.35,
                            decoration: BoxDecoration(
                              border:
                                  Border.all(color: AppColor.grey, width: 3),
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(
                              child: controller.isUpdating == RxBool(true)
                                  ? CircularProgressIndicator(
                                      color: AppColor.mainColor,
                                    )
                                  : ChatCacheImage(
                                      image:
                                          user?.businessInfo?.companyLogo ?? '',
                                      width: screenWidth * 0.35,
                                      height: screenWidth * 0.35,
                                      isNetworkImage:
                                          user?.businessInfo?.companyLogo != "",
                                      emptyWidget: ChatCacheImage(
                                        image: AppList.dummyProfile,
                                        width: screenWidth * 0.35,
                                        height: screenWidth * 0.35,
                                        isNetworkImage: true,
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 10,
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
                  ),
                  // Center(
                  //   child: Stack(
                  //     children: [
                  //       CircleAvatar(
                  //         radius: 50,
                  //         backgroundColor: Colors.teal.withOpacity(0.1),
                  //         child: SvgPicture.asset(
                  //           AppImages.companyLogo,
                  //           height: 60,
                  //           width: 60,
                  //         ),
                  //       ),
                  //       Positioned(
                  //         bottom: 0,
                  //         right: 0,
                  //         child: CircleAvatar(
                  //           radius: 16,
                  //           backgroundColor: Colors.white,
                  //           child: Icon(
                  //             Icons.edit,
                  //             size: 16,
                  //             color: AppColor.mainColor,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  const SizedBox(height: 16),
                  MyTextPoppins(
                    text: user?.authInfo?.name?.capitalize ?? "",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 16),

                  ..._buildSettingsList(context, isSmallScreen),

                  // Logout Button
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => CustomBottomSheet(
                            title:
                                "Are you sure you want to logout from your account?",
                            showButton: true,
                            otherButtonText: "Cancel",
                            buttonText: "Logout",
                            onButtonPressed: () {
                              print('bottom sheet button pressed for accept');
                              controller.logout(context);
                            },
                            showCrossButton: true,
                            height: AppSizer.height * 0.3,
                            autoClose: false,
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColor.mainColor,
                        side: const BorderSide(color: AppColor.mainColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 24),
                      ),
                      icon: const Icon(Icons.logout),
                      label: Text(
                        "Logout",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  void showImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOption(
                    icon: AppImages.cameraIcon,
                    label: "Camera",
                    color: Colors.orange.shade100,
                    onTap: () =>
                        controller.changeProfilePicture(ImageSource.camera),
                  ),
                  SizedBox(
                    width: AppSizer.width * 0.09,
                  ),
                  _buildOption(
                    icon: AppImages.galleryIcon,
                    label: "Gallery",
                    color: Colors.green.shade100,
                    onTap: () =>
                        controller.changeProfilePicture(ImageSource.gallery),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOption({
    required String icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(icon),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: AppSizer.fontSize15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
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
            "iconPath": AppImages.serviceArea,
            "label": "Services Area Details",
            "route": AppRouter.update_services_area
          },
          // Need to be discussed
          // {
          //   "iconPath": AppImages.bankIcon,
          //   "label": "Bank Details",
          //   "route": AppRouter.bankDetails
          // },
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
            "label": "My Completed Jobs",
            "route": AppRouter.myCompletedJobs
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
          {
            "iconPath": AppImages.accountSettingsIcon,
            "label": "Account Settings",
            "route": AppRouter.accountSettings
          },
          // {
          //   "iconPath": AppImages.accountSettingsIcon,
          //   "label": "Calculator",
          //   "route": AppRouter.calculatorDesign
          // },
        ],
      },
      {
        "title": "Legal",
        "items": [
          {
            "iconPath": AppImages.privacyPIcon,
            "label": "Privacy Policy",
            "route": AppRouter.privacyPolicy
          },
          {
            "iconPath": AppImages.tAndCIcon,
            "label": "Terms of Service",
            "route": AppRouter.termsConditions
          },
          {
            "iconPath": AppImages.faqIcon,
            "label": "FAQs",
            "route": AppRouter.faq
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
