
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/utils/constants/app_list.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_utils.dart'; 
import '../../auth/model/provider_model.dart';
import '../../chat_module/helper/chat_cache_image.dart';
import '../../services/view/widgets/service_cards.dart';
import 'skip_hire_card.dart'; 

final CurrentUserController curUserController = Get.find();

Widget buildGridContent(
      List<Map<String, String>> services, List<String> junkServices) {
    // Filter the services that exist in junkServices
    final filteredServices = services
        .where((service) => junkServices.contains(service['title']))
        .toList();

    return filteredServices.isEmpty
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.info_circle_fill,
                size: 24,
                color: Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                'No Junk Removal Services',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          )
        : Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GridView.builder(
              itemCount: filteredServices.length, // Use filtered list
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 4,
                childAspectRatio: 3 / 3,
              ),
              itemBuilder: (context, index) {
                final service =
                    filteredServices[index]; // Get from filtered list
                return ServiceCard(
                  title: service['title']!,
                  iconPath: service['icon']!,
                  isSelected: true,
                  isProfile: false,
                  onTap: () {},
                );
              },
            ),
          );
  }

  Widget buildSkipHireTab() {
    final isLoading = curUserController.isLoading.value;
    final skipData = curUserController.skipSizes;

    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColor.mainColor),
      );
    }

    if (skipData.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: AppSizer.height * 0.1),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.info_circle_fill,
                size: 24,
                color: Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                'No Skip Hire Services',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          )
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: skipData.length,
      itemBuilder: (context, index) {
        final skip = skipData[index];
        final price = skip.priceRange?.trim();
        final formattedPrice =
            (price != null && price.isNotEmpty) ? price : 'Price unavailable';

        return SkipHireCard(
          title: skip.name ?? 'Skip Hire',
          price: formattedPrice,
          imageUrl: skip.image ?? '',
        );
      },
    );
  }

  Widget buildAboutTab(
      String detail, String email, String location, String contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // About the Company Section
          Text(
            "About the Company",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            detail.isNotEmpty ? detail : 'Unavailable',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),

          // Contact Details Section
          Text(
            "Contact Details :",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Email Contact
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/email_icon.svg',
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  email.isNotEmpty ? email : 'Unavailable',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Address Contact
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/location_icon.svg',
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  location.isNotEmpty ? location : 'Unavailable',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Phone Contact
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/contact_icon.svg',
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  contact.isNotEmpty ? contact : 'Unavailable',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildReviewsTab(List<Reviews> reviewsList) {
    // Calculate the average rating
    double averageRating = AppUtils.calculateAverageRating(reviewsList);

    // Get star distribution (1 to 5 star ratings count)
    Map<int, int> starRatings = AppUtils.getStarRatings(reviewsList);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Client Ratings & Reviews Title
          Text(
            "Client Ratings & Reviews",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Ratings Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Average Rating
              Column(
                children: [
                  Text(
                    averageRating.toStringAsFixed(1),
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColor.mainColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${reviewsList.length} reviews",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),

              // Rating Bars
              Expanded(
                  child: Column(
                  children: List.generate(5, (index) {
                    final star = 5 - index;
                    final count = starRatings[star] ?? 0;
                    final percentage = reviewsList.isEmpty
                        ? 0.0
                        : (count / reviewsList.length).clamp(0.0, 1.0);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Row(
                        children: [
                          Text(
                            "$star",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: LinearProgressIndicator(
                              value: percentage,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation(AppColor.mainColor),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "$count",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),

          // All Reviews Title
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

              // Dropdown Menu
              DropdownButton<String>(
                value: "Recent Reviews",
                items: const [
                  DropdownMenuItem(
                    value: "Recent Reviews",
                    child: Text("Recent Reviews"),
                  ),
                  DropdownMenuItem(
                    value: "Old Reviews",
                    child: Text("Recent Reviews"),
                  ),
                  DropdownMenuItem(
                    value: "Highest Rated",
                    child: Text("Highest Rated"),
                  ),
                  DropdownMenuItem(
                    value: "Lowest Rated",
                    child: Text("Lowest Rated"),
                  ),
                ],
                onChanged: (value) {},
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black,
                ),
                underline: const SizedBox(), // Remove the underline
                icon: const Icon(Icons.keyboard_arrow_down),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Review List
          reviewsList.isEmpty
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: AppSizer.height * 0.1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          CupertinoIcons.star,
                          size: 24,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'No ratings available',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    )
                  ],
                )
              : ListView.builder(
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
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: ChatCacheImage(
                  image: review.profilePic ?? '',
                  width: AppSizer.width * 0.1,
                  height: AppSizer.width * 0.1,
                  isNetworkImage: false,
                  emptyWidget: ChatCacheImage(
                    image: AppList.dummyProfile,
                    width: AppSizer.width * 0.1,
                    height: AppSizer.width * 0.1,
                    isNetworkImage: true,
                  ),
                  fit: BoxFit.cover,
                ),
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
  }
