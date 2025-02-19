import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';

class RatingReviewScreen extends StatefulWidget {
  const RatingReviewScreen({super.key});

  @override
  State<RatingReviewScreen> createState() => _RatingReviewScreenState();
}

class _RatingReviewScreenState extends State<RatingReviewScreen> {

  late CurrentUserController curUserController;
  @override
  void initState() {
    super.initState();
    curUserController = Get.find();
  }

  @override
  Widget build(BuildContext context) {
    var data = curUserController.providerModel.value;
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
                      '${_calculateAverageRating(data?.reviews ?? []) ?? 0.0}',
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
                      '( ${_getStarRatings(data?.reviews ?? [])[6] ?? 0.0} review)',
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
                  return _buildReviewCard(context,data?.reviews ?? []);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard(BuildContext context, List<Reviews> reviewsList) {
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

// Function to calculate the average rating
  double _calculateAverageRating(List<Reviews> reviewsList) {
    if (reviewsList.isEmpty) return 0.0;
    double totalRating = 0;
    for (var review in reviewsList) {
      totalRating += review.rating ?? 0;
    }
    return totalRating / reviewsList.length;
  }

// Function to calculate the star rating distribution (1 to 5 stars)
  Map<int, int> _getStarRatings(List<Reviews> reviewsList) {
    Map<int, int> starRatings = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0}; // 6 represents total reviews count

    int totalReviews = 0; // To count all reviews, including those with no rating

    for (var review in reviewsList) {
      final rating = review.rating?.toInt();

      // Increment total reviews count
      totalReviews++;

      if (rating != null && starRatings.containsKey(rating)) {
        starRatings[rating] = (starRatings[rating] ?? 0) + 1;
      }
    }

    // Set the total reviews count in the map (6 represents total reviews)
    starRatings[6] = totalReviews;

    return starRatings;
  }
}
