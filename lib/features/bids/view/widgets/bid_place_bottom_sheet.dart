import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';

class BidPlacedBottomSheet extends StatelessWidget {
  const BidPlacedBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizer.width,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close Button
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.close, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 10),

          // Success Text
          Text(
            "Bid Placed Successfully!",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // Check Icon
          SvgPicture.asset(
            'assets/icons/success_icon.svg', // Replace with your actual SVG path
            height: 60,
            width: 60,
          ),
          const SizedBox(height: 16),

          // Subtext
          Text(
            "Your Bid has been successfully placed.",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
