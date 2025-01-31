import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/routing/router.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class BidCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String customerName;
  final String location;
  final String description;
  final String date;
  final String primaryButtonText;
  final String secondaryButtonText;
  final String secondaryButtonIconPath;
  final VoidCallback onSecondaryButtonPressed; // Callback function

  const BidCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.customerName,
    required this.location,
    required this.description,
    required this.date,
    required this.primaryButtonText,
    required this.secondaryButtonText,
    required this.secondaryButtonIconPath,
    required this.onSecondaryButtonPressed, // Pass the function
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(iconPath, height: 24, width: 24),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildLabelText('Customer Name: ', customerName),
            _buildLabelText('Location: ', location),
            _buildLabelText('Description: ', description),
            _buildLabelText('Service Date: ', date),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: SvgPicture.asset(AppImages.cancelIcon),
                  label: Text(
                    primaryButtonText,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 28),
                OutlinedButton.icon(
                  onPressed: onSecondaryButtonPressed, // Dynamic function call
                  icon: SvgPicture.asset(secondaryButtonIconPath),
                  label: Text(
                    secondaryButtonText,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColor.mainColor,
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String customerName;
  final String location;
  final String description;
  final String date;
  final String primaryButtonText;
  final String secondaryButtonText;
  final String secondaryButtonIconPath;

  const JobCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.customerName,
    required this.location,
    required this.description,
    required this.date,
    required this.primaryButtonText,
    required this.secondaryButtonText,
    required this.secondaryButtonIconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(iconPath, height: 24, width: 24),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildLabelText('Customer Name: ', customerName),
            _buildLabelText('Location: ', location),
            _buildLabelText('Description: ', description),
            _buildLabelText('Service Date: ', date),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: SvgPicture.asset(AppImages.cancelIcon),
                  label: Text(
                    primaryButtonText,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: SvgPicture.asset(AppImages.placeBidIcon),
                  label: Text(
                    secondaryButtonText,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColor.mainColor,
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
