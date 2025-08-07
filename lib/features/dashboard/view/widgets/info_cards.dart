import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoCards extends StatelessWidget {
  final String title;
  final String count;
  final Color color;
  final double? width;
  final double? height;

  const InfoCards({
    super.key,
    required this.title,
    required this.count,
    required this.color,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width, // Apply width if provided
      height: height, // Apply height if provided
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w400),
          ),
          SizedBox(height: 14),
          Text(
            count,
            style:
                GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
