import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../utils/components/app_bar/custom_app_bar.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Notifications'),
      body: ListView(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.02),
        children: [
          NotificationItem(
            icon: Icons.local_shipping,
            heading: 'New Skip Hire Booking!',
            description: 'You have a new skip hire booking with Liam Byrne.',
            onTap: () {
              Get.toNamed(AppRouter.bids);
            },
          ),
          SizedBox(height: height * 0.015),
          NotificationItem(
            icon: Icons.check_circle,
            heading: 'Your Bid Has Been Accepted!',
            description:
                'Liam Byrne has accepted your bid for the junk removal job.',
            onTap: () {
              Get.toNamed(AppRouter.bids);
            },
          ),
        ],
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final IconData icon;
  final String heading;
  final String description;
  final VoidCallback onTap;

  const NotificationItem({
    super.key,
    required this.icon,
    required this.heading,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.blue, size: width * 0.08),
              SizedBox(width: width * 0.03),
              Expanded(
                child: Text(
                  heading,
                  style: GoogleFonts.poppins(
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue.shade700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Padding(
            padding: EdgeInsets.only(left: width * 0.11),
            child: Text(
              description,
              style: GoogleFonts.poppins(
                fontSize: width * 0.04,
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(height: height * 0.01),
          Padding(
            padding: EdgeInsets.only(left: width * 0.11),
            child: GestureDetector(
              onTap: onTap,
              child: Text(
                'View Booking Details',
                style: GoogleFonts.poppins(
                  fontSize: width * 0.04,
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
