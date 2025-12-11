import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

import '../../controller/notification_management_controller.dart';

class NotificationManagement extends StatelessWidget {
  NotificationManagement({super.key});

  final NotificationManagementController controller =
      Get.put(NotificationManagementController());

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Notifications",    
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isSmallScreen ? 16.0 : 24.0,
          vertical: 16.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => _buildSwitchTile(
                  title: "Push Notifications",
                  subtitle:
                      "Stay updated on all the latest service activities and job opportunities.",
                  value: controller.pushNotifications.value,
                  onChanged: (value) =>
                      controller.togglePushNotifications(value),
                )),
            const Divider(height: 24, thickness: 1, color: Colors.grey),
            Obx(() => _buildSwitchTile(
                  title: "Available Bids",
                  subtitle: "Get real-time alerts of bids available.",
                  value: controller.availableBids.value,
                  onChanged: (value) => controller.toggleAvailableBids(value),
                )),
            const Divider(height: 24, thickness: 1, color: Colors.grey),
            Obx(() => _buildSwitchTile(
                  title: "Bid Confirmations",
                  subtitle:
                      "Instantly know when your bid is confirmed and ready to go.",
                  value: controller.bidConfirmations.value,
                  onChanged: (value) =>
                      controller.toggleBidConfirmations(value),
                )),
          ],
        ),
      ),
    );
  }

  // Helper widget to build each toggle switch with a title and subtitle
  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor:AppColor.mainColor,
          inactiveThumbColor: Colors.grey,
          inactiveTrackColor: Colors.grey[300],
        ),
      ],
    );
  }
}
