import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';

class RatingReviewScreen extends StatelessWidget {
  const RatingReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Rating & Reviews'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // Average Rating and Total Reviews
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      "4.8",
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < 4
                              ? Icons.star
                              : Icons.star_half, // Full or half stars
                          color: Colors.orange,
                          size: 20,
                        );
                      }),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "154",
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Reviews",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Reviews List
            Expanded(
              child: ListView.builder(
                itemCount: 5, // Static number for now
                itemBuilder: (context, index) {
                  return _buildReviewCard(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reviewer Info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage('assets/images/chat_profile.png'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ciara N.",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Jul 21, 2024 • 11:59 am • Household Junk Removal",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              // Rating Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.mainColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "4.5",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColor.mainColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Review Content
          Text(
            "I'm so impressed with the efficiency and professionalism of the junk removal team. They were quick, careful, and made sure to dispose of everything responsibly. My home looks fantastic now!",
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          const SizedBox(height: 8),

          // View More / Less Button
          GestureDetector(
            onTap: () {
              // Add logic for expanding or collapsing text
            },
            child: Text(
              "view more",
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColor.mainColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
