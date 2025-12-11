import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; 
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart'; 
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
                      _calculateAverageRating(data?.reviews ?? [])
                          .toStringAsFixed(1),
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
    // Filter options and state
    final filterOptions = const [
      "Recent Reviews",
      "Old Reviews",
      "Highest Rated",
      "Lowest Rated",
    ];
    String selectedFilter = filterOptions.first;
    final Set<int> expanded = {};

    DateTime _parseDate(String? value) =>
        DateTime.tryParse(value ?? '') ??
        DateTime.fromMillisecondsSinceEpoch(0);

    List<Reviews> _applyFilter(List<Reviews> source, String filter) {
      final list = List<Reviews>.from(source);
      switch (filter) {
        case "Old Reviews":
          list.sort((a, b) =>
              _parseDate(a.createdAt).compareTo(_parseDate(b.createdAt)));
          break;
        case "Highest Rated":
          list.sort(
              (b, a) => (a.rating ?? 0).compareTo(b.rating ?? 0));
          break;
        case "Lowest Rated":
          list.sort(
              (a, b) => (a.rating ?? 0).compareTo(b.rating ?? 0));
          break;
        case "Recent Reviews":
        default:
          list.sort((b, a) =>
              _parseDate(a.createdAt).compareTo(_parseDate(b.createdAt)));
      }
      return list;
    }

    return StatefulBuilder(builder: (context, setState) {
      final filteredReviews = _applyFilter(reviewsList, selectedFilter);

      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header and filter dropdown
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "All Reviews",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                DropdownButton<String>(
                  value: selectedFilter,
                  items: filterOptions
                      .map((option) => DropdownMenuItem(
                            value: option,
                            child: Text(option),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => selectedFilter = value);
                  },
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                  underline: const SizedBox(),
                  icon: const Icon(Icons.keyboard_arrow_down),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Review List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredReviews.length,
              itemBuilder: (context, index) {
                final review = filteredReviews[index];
                final reviewText = review.review ?? "No Review Provided";
                final isExpanded = expanded.contains(index);
                // Simple heuristic: show toggle when the text is long enough to wrap
                final shouldShowToggle = reviewText.trim().length > 120;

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
                        reviewText,
                        maxLines: isExpanded ? null : 2,
                        overflow:
                            isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                      if (shouldShowToggle)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isExpanded) {
                                expanded.remove(index);
                              } else {
                                expanded.add(index);
                              }
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              isExpanded ? "View less" : "View more",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: AppColor.mainColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
    });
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
