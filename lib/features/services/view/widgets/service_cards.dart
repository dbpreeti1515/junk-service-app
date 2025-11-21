import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/constants/app_images.dart';

import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;
  final bool? isProfile;

  const ServiceCard({
    super.key,
    required this.title,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
    this.isProfile = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.teal : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    iconPath,
                    height: 30,
                    // color: Colors.black,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                ],
              ),
            ),
            isSelected && isProfile == true
                ? Positioned(
                    top: 4,
                    right: 4,
                    child: SvgPicture.asset(
                      AppImages.tickIcon, // Use tick icon from assets
                      height: 20,
                      // color: Colors.teal,
                    ),
                  )
                : SizedBox()
          ],
        ),
      ),
    );
  }
}

class SkipServiceCard extends StatelessWidget {
  final String name;
  final String image;
  final String dimension;
  final String capacity;
  final bool isSelected;
  final VoidCallback onTap;

  const SkipServiceCard({
    super.key,
    required this.name,
    required this.image,
    required this.dimension,
    required this.capacity,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.teal : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    image,
                    height: AppSizer.height * 0.09,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return CustomShimmer(
                        height: AppSizer.height * 0.09,
                        width: double.infinity,
                        borderRadius: 8,
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image,
                          size: 50, color: Colors.grey);
                    },
                  ),
                ),
                SizedBox(height: AppSizer.height * 0.01),
                Center(
                  child: MyTextPoppins(
                    text: name,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: AppSizer.height * 0.01),
                MyTextPoppins(
                    text: "Dimensions: $dimension",
                    fontSize: 14,
                    color: Colors.black54),
                MyTextPoppins(
                    text: "Capacity: $capacity",
                    fontSize: 14,
                    color: Colors.black54),
              ],
            ),
            if (isSelected)
              Positioned(
                top: 4,
                right: 4,
                child: SvgPicture.asset(
                  AppImages.tickIcon,
                  height: 20,
                  // color: Colors.teal,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
