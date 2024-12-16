import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';

class NotificationManagement extends StatefulWidget {
  const NotificationManagement({super.key});

  @override
  State<NotificationManagement> createState() =>
      _NotificationManagement();
}

class _NotificationManagement
    extends State<NotificationManagement> {
  // Toggle states for the switches
  bool isPushNotificationsEnabled = true;
  bool isAvailableBidsEnabled = false;
  bool isBidConfirmationsEnabled = false;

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
            _buildSwitchTile(
              title: "Push Notifications",
              subtitle:
                  "Stay updated on all the latest service activities and job opportunities.",
              value: isPushNotificationsEnabled,
              onChanged: (value) {
                setState(() {
                  isPushNotificationsEnabled = value;
                });
              },
            ),
            const Divider(height: 24, thickness: 1, color: Colors.grey),
            _buildSwitchTile(
              title: "Available Bids",
              subtitle: "Get real-time alerts of bids available.",
              value: isAvailableBidsEnabled,
              onChanged: (value) {
                setState(() {
                  isAvailableBidsEnabled = value;
                });
              },
            ),
            const Divider(height: 24, thickness: 1, color: Colors.grey),
            _buildSwitchTile(
              title: "Bid Confirmations",
              subtitle:
                  "Instantly know when your bid is confirmed and ready to go.",
              value: isBidConfirmationsEnabled,
              onChanged: (value) {
                setState(() {
                  isBidConfirmationsEnabled = value;
                });
              },
            ),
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
          activeColor: Colors.teal,
          inactiveThumbColor: Colors.grey,
          inactiveTrackColor: Colors.grey[300],
        ),
      ],
    );
  }
}
