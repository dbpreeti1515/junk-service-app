import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/controller/bid_screen_controller.dart';
import 'package:junk_removal_provider/features/jobs/controller/job_screen_controller.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';

class ToggleWidget extends StatelessWidget {
  final BidScreenController controller;
  const ToggleWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(() {
      return Row(
        children: [
          // For Junk Removal
          GestureDetector(
            onTap: () => controller.showSkipDetails.value = true,
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: 8, horizontal: screenWidth * 0.065),
              decoration: BoxDecoration(
                color: controller.showSkipDetails.value
                    ? AppColor.mainColor
                    : Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(2),
                    bottomLeft: Radius.circular(2)),
                border: Border.all(color: AppColor.mainColor),
              ),
              child: MyTextPoppins(
                text: "Junk Removal",
                fontSize: screenWidth * 0.041,
                color: controller.showSkipDetails.value
                    ? Colors.white
                    : AppColor.mainColor,
              ),
            ),
          ),
          // For Skip Hire
          GestureDetector(
            onTap: () => controller.showSkipDetails.value = false,
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: 8, horizontal: screenWidth * 0.12),
              decoration: BoxDecoration(
                color: controller.showSkipDetails.value
                    ? Colors.white
                    : AppColor.mainColor,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(2),
                    bottomRight: Radius.circular(2)),
                border: Border.all(color: AppColor.mainColor),
              ),
              child: MyTextPoppins(
                text: "Skip Hire",
                fontSize: screenWidth * 0.041,
                color: controller.showSkipDetails.value
                    ? AppColor.mainColor
                    : Colors.white,
              ),
            ),
          ),
        ],
      );
    });
  }
}


class JobToggleWidget extends StatelessWidget {
  final JobScreenController controller;
  const JobToggleWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(() {
      return Row(
        children: [
          // For Junk Removal
          GestureDetector(
            onTap: () => controller.showSkipDetails.value = true,
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: 8, horizontal: screenWidth * 0.065),
              decoration: BoxDecoration(
                color: controller.showSkipDetails.value
                    ? AppColor.mainColor
                    : Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(2),
                    bottomLeft: Radius.circular(2)),
                border: Border.all(color: AppColor.mainColor),
              ),
              child: MyTextPoppins(
                text: "Junk Removal",
                fontSize: screenWidth * 0.041,
                color: controller.showSkipDetails.value
                    ? Colors.white
                    : AppColor.mainColor,
              ),
            ),
          ),
          // For Skip Hire
          GestureDetector(
            onTap: () => controller.showSkipDetails.value = false,
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: 8, horizontal: screenWidth * 0.12),
              decoration: BoxDecoration(
                color: controller.showSkipDetails.value
                    ? Colors.white
                    : AppColor.mainColor,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(2),
                    bottomRight: Radius.circular(2)),
                border: Border.all(color: AppColor.mainColor),
              ),
              child: MyTextPoppins(
                text: "Skip Hire",
                fontSize: screenWidth * 0.041,
                color: controller.showSkipDetails.value
                    ? AppColor.mainColor
                    : Colors.white,
              ),
            ),
          ),
        ],
      );
    });
  }
}