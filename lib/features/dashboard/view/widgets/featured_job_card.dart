import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_shimmer.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/model/provider_model.dart';
import '../../../bids/controller/bid_screen_controller.dart';
import '../../../bids/view/skip_flow/placed_skip_bid.dart';
import '../../../dashboard/controller/dashboard_controller.dart';

class FeaturedJobCard extends StatefulWidget {
  const FeaturedJobCard({super.key});

  @override
  State<FeaturedJobCard> createState() => _FeaturedJobCardState();
}

class _FeaturedJobCardState extends State<FeaturedJobCard> {
  final BidScreenController controller = Get.put(BidScreenController());
  final DashboardController dashboardController = DashboardController.instance;

  final CurrentUserController currentUserController = Get.find();

  String emptyImage =
      'https://img.freepik.com/free-vector/flat-design-house-moving-concept-with-truck_23-2148665508.jpg?t=st=1744790001~exp=1744793601~hmac=6f63cd9180f2bb42239840a6c4ac67f40bd914d2482430332b6dcbf5b134c2eb&w=996';

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final provider = currentUserController.providerModel.value;
      final selection = controller.getDashboardBidSelection(provider?.serviceType);
      
      // Simple and clear state management (matching pattern from other screens):
      // 1. If dashboard is loading provider → show shimmer
      // 2. If bids are loading → show shimmer  
      // 3. If not loading and no featured job → show empty
      // 4. Otherwise → show real data
      final isDashboardLoading = dashboardController.isLoading.value;
      final isBidsLoading = selection.isLoading;
      final shouldShowLoading = isDashboardLoading || isBidsLoading;
      
      // Update featured job loading state
      dashboardController.updateFeaturedJobLoading(shouldShowLoading);

      // Show shimmer first (loading state)
      if (shouldShowLoading) {
        return _buildLoadingCard();
      }

      // Show empty state if no featured job available
      final featured = selection.featured;
      if (featured == null) {
        return _buildEmptyJobCard();
      }

      // Show real data
      if (featured.isSkip) {
        final bid = featured.skipBid!;
        final imageUrl = bid.image ?? emptyImage;

        return GestureDetector(
          onTap: () {
            Get.to(() => PlacedSkipBid(
                skip: bid,
                // addedNotes: null,
                bidedAmount: null,
                origin: 'home'));
          },
          child: _buildSkipJobCard(bid: bid, imageUrl: imageUrl),
        );
      } else {
        final bid = featured.junkBid!;
        final imageUrl = (bid.images != null && bid.images!.isNotEmpty)
            ? bid.images!.first
            : emptyImage;

        return GestureDetector(
          onTap: () {
            Get.to(() => PlaceBidScreen(
                bid: bid,
                // addedNotes: null,
                bidedAmount: null,
                origin: 'home'));
          },
          child: _buildJobCard(bid: bid, imageUrl: imageUrl),
        );
      }
    });
  }

  Widget _buildJobCard({
    required BidModelClass bid,
    String? imageUrl,
  }) {
    final height = MediaQuery.of(context).size.height;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Featured Job',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Get.toNamed(AppRouter.bids,
                      arguments: {'origin': 'featuredJob'});
                },
                child: Text(
                  "View All",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColor.black,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Image.network(
                  imageUrl ?? emptyImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: height * 0.225,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return CustomShimmer(
                        height: height * 0.225,
                        width: double.infinity,
                        borderRadius: 12,
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: CustomShimmer(
                        height: height * 0.225,
                        width: double.infinity,
                        borderRadius: 12,
                      ),
                    ); // Show error icon if image fails to load
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Job Info and Place Bid Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Job Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: AppSizer.width * 0.44,
                      child: MyTextPoppins(
                        text: bid.junkType?.capitalize ?? 'Unknown Junk',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    MyTextPoppins(
                      text: bid.location?.capitalize ?? '',
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),

              // "Place Bid" Button
              SizedBox(
                width: AppSizer.width * 0.38,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.to(() => PlaceBidScreen(
                        bid: bid,
                        // addedNotes: null,
                        bidedAmount: null,
                        origin: 'home'));
                  },
                  icon: SvgPicture.asset('assets/icons/coin_bag.svg'),
                  label: Text(
                    'Place Quote',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkipJobCard({
    required SkipModelClass bid,
    String? imageUrl,
  }) {
    final height = MediaQuery.of(context).size.height;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Featured Job',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Get.toNamed(AppRouter.bids,
                      arguments: {'origin': 'featuredJob'});
                },
                child: Text(
                  "View All",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColor.black,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Image.network(
                  imageUrl ?? emptyImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: height * 0.225,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return CustomShimmer(
                        height: height * 0.225,
                        width: double.infinity,
                        borderRadius: 12,
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: CustomShimmer(
                        height: height * 0.225,
                        width: double.infinity,
                        borderRadius: 12,
                      ),
                    ); // Show error icon if image fails to load
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Job Info and Place Bid Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Job Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: AppSizer.width * 0.44,
                      child: MyTextPoppins(
                        text: bid.junkType?.capitalize ?? 'Unknown Junk',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    MyTextPoppins(
                      text: bid.address?.capitalize ?? '',
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),

              // "Place Bid" Button
              SizedBox(
                width: AppSizer.width * 0.38,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.to(() => PlacedSkipBid(
                        skip: bid,
                        // addedNotes: null,
                        bidedAmount: null,
                        origin: 'home'));
                  },
                  icon: SvgPicture.asset('assets/icons/coin_bag.svg'),
                  label: Text(
                    'Place Quote',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCard() {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    // return Container(
    //   margin: const EdgeInsets.symmetric(vertical: 12),
    //   padding: const EdgeInsets.all(16),
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     borderRadius: BorderRadius.circular(8),
    //     boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Text(
    //             'Featured Job',
    //             style: GoogleFonts.poppins(
    //                 fontSize: 16, fontWeight: FontWeight.bold),
    //           ),
    //           TextButton(
    //             onPressed: () {},
    //             child: Text(
    //               "View All",
    //               style: GoogleFonts.poppins(
    //                 fontSize: 14,
    //                 color: AppColor.black,
    //                 decoration: TextDecoration.underline,
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //       ClipRRect(
    //         borderRadius: BorderRadius.circular(12),
    //         child: CustomShimmer(
    //           height: height * 0.225,
    //           width: double.infinity,
    //           borderRadius: 12,
    //         ),
    //       ),
    //       const SizedBox(height: 12),
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Expanded(
    //             child: Column(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 CustomShimmer(
    //                   height: 18,
    //                   width: AppSizer.width * 0.4,
    //                   borderRadius: 8,
    //                 ),
    //                 const SizedBox(height: 6),
    //                 CustomShimmer(
    //                   height: 16,
    //                   width: AppSizer.width * 0.3,
    //                   borderRadius: 8,
    //                 ),
    //               ],
    //             ),
    //           ),
    //           CustomShimmer(
    //             height: 36,
    //             width: AppSizer.width * 0.35,
    //             borderRadius: 8,
    //           ),
    //         ],
    //       ),
    //     ],
    //   ),
    // );
    return CustomShimmer(
      height: height * 0.3, 
      width: width,
      borderRadius: 12,
      );
  
  }

  Widget _buildEmptyJobCard() {
    final height = MediaQuery.of(context).size.height;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Featured Job',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Get.toNamed(AppRouter.bids,
                      arguments: {'origin': 'featuredJob'});
                },
                child: Text(
                  "View All",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColor.black,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomShimmer(
                    height: height * 0.225,
                    width: double.infinity,
                    borderRadius: 12,
                  ),
                ),
                Image.network(
                  emptyImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: height * 0.225,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return CustomShimmer(
                        height: height * 0.225,
                        width: double.infinity,
                        borderRadius: 12,
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: CustomShimmer(
                        height: height * 0.225,
                        width: double.infinity,
                        borderRadius: 12,
                      ),
                    ); // Show error icon if image fails to load
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Job Info and Place Bid Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Job Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: AppSizer.width * 0.45,
                      child: MyTextPoppins(
                        text: 'No Job Available',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    MyTextPoppins(
                      text: 'Data will show once User upload Job Request',
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
