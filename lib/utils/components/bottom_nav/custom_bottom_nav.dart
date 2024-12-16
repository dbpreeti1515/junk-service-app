import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

import 'controller/bottom_nav_controller.dart';

class CustomBottomNavBar extends StatelessWidget {
  CustomBottomNavBar({super.key});

  final List<String> _routes = [
    '/home',
    '/bids',
    '/my-jobs',
    '/messages',
    '/profile',
  ];

  final BottomNavController navController = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;

    final selectedIndex = _routes.indexOf(currentRoute);

    if (selectedIndex != -1) {
      navController.selectedIndex.value = selectedIndex;
    }

    return Obx(() {
      return Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(5, (index) {
            return _buildBottomNavItem(
              label: _getLabelForIndex(index),
              selectedIconPath: _getIconPathForIndex(index, true),
              unselectedIconPath: _getIconPathForIndex(index, false),
              index: index,
            );
          }),
        ),
      );
    });
  }

  Widget _buildBottomNavItem(
     {
    required String label,
    required String selectedIconPath,
    required String unselectedIconPath,
    required int index,
  }) {
    final isSelected = navController.selectedIndex.value == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (navController.selectedIndex.value != index) {
            navController.changeIndex(index);
            Get.offAllNamed(_routes[index]);
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            SvgPicture.asset(
              isSelected ? selectedIconPath : unselectedIconPath,
              width: 24,
            ),
            const SizedBox(height: 6),

            // Label
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColor.mainColor : Colors.grey,
              ),
            ),

            // Indicator for selected item
            if (isSelected)
              SvgPicture.asset(
                "assets/icons/indicator.svg",
              )
          ],
        ),
      ),
    );
  }

  // Helper to get the label for a specific index
  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return "Home";
      case 1:
        return "Bids";
      case 2:
        return "My Jobs";
      case 3:
        return "Messages";
      case 4:
        return "Profile";
      default:
        return "";
    }
  }

  // Helper to get selected or unselected icon path for a specific index
  String _getIconPathForIndex(int index, bool isSelected) {
    switch (index) {
      case 0:
        return isSelected
            ? "assets/icons/home_selected.svg"
            : "assets/icons/home_icon.svg";
      case 1:
        return isSelected
            ? "assets/icons/bids_selected.svg"
            : "assets/icons/bids_icon.svg";
      case 2:
        return isSelected
            ? "assets/icons/jobs_selected.svg"
            : "assets/icons/jobs_icon.svg";
      case 3:
        return isSelected
            ? "assets/icons/message_selected.svg"
            : "assets/icons/message_icon.svg";
      case 4:
        return isSelected
            ? "assets/icons/profile_selected.svg"
            : "assets/icons/profile_icon.svg";
      default:
        return "";
    }
  }
}
