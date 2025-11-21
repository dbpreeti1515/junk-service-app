import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';
import '../../../chat_module/helper/chat_text.dart';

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
    curUserController.fetchProviderData();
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
                      '${_getStarRatings(data?.reviews ?? [])[6] ?? 0.0}',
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
            data?.reviews == null
                ? SizedBox(
                    height: AppSizer.height * 0.6,
                    width: AppSizer.width,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.captions_bubble,
                          color: Colors.grey,
                          size: AppSizer.width * 0.1,
                        ),
                        SizedBox(height: AppSizer.height * 0.01),
                        ChatText(
                          text: "No Reviews Available",
                          fontSize: AppSizer.width * 0.038,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        )
                      ],
                    ),
                  )
                : _buildReviewsTab(data?.reviews ?? []),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewsTab(List<Reviews> reviewsList) {
    // Calculate the average rating
    double averageRating = _calculateAverageRating(reviewsList);

    // Get star distribution (1 to 5 star ratings count)
    Map<int, int> starRatings = _getStarRatings(reviewsList);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Review List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: reviewsList.length,
            itemBuilder: (context, index) {
              return _buildReviewCard(reviewsList[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(Reviews review) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(
                    review.profilePic ?? "assets/images/chat_profile.png"),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.name ?? "Anonymous",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      review.createdAt ?? "Unknown Date",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.mainColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  review.rating?.toStringAsFixed(1) ?? "0.0",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            review.review ?? "No Review Provided",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "view more",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColor.mainColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  } //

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
    Map<int, int> starRatings = {
      1: 0,
      2: 0,
      3: 0,
      4: 0,
      5: 0,
      6: 0
    }; // 6 represents total reviews count

    int totalReviews =
        0; // To count all reviews, including those with no rating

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
