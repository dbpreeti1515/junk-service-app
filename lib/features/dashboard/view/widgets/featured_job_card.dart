import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_list.dart';
import 'package:junk_removal_provider/utils/constants/app_shimmer.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';
import '../../../bids/controller/bid_screen_controller.dart';
import '../../../navigation/controller/navigation_controller.dart';
import '../../../navigation/view/navigation_menu.dart';

class FeaturedJobCard extends StatefulWidget {
  const FeaturedJobCard({super.key});

  @override
  State<FeaturedJobCard> createState() => _FeaturedJobCardState();
}

class _FeaturedJobCardState extends State<FeaturedJobCard> {
  final BidScreenController controller = Get.put(BidScreenController());
  final CurrentUserController currentUserController = Get.find();

  String emptyImage = 'https://img.freepik.com/free-vector/flat-design-house-moving-concept-with-truck_23-2148665508.jpg?t=st=1744790001~exp=1744793601~hmac=6f63cd9180f2bb42239840a6c4ac67f40bd914d2482430332b6dcbf5b134c2eb&w=996';

  @override
  Widget build(BuildContext context) {
    String providerId =
        currentUserController.providerModel.value?.authInfo?.userId ?? "";
    return StreamBuilder<List<BidModelClass>>(
        stream: controller.fetchJunkRemovalBids(providerId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildJobCard(isLoading: true);
          }

          if (!snapshot.hasData) {
            return _buildJobCard(isLoading: true);
          }

          var filteredBids = snapshot.data ?? [];

          if (filteredBids.isEmpty) {
            return _buildEmptyJobCard();
          }

          // print("Snapshot Data: ${snapshot.data}");
          print("Filtered Bids Length: ${filteredBids.length}");
          print("------ filter bid length ${filteredBids.length.toString()}");

          // if (filteredBids.isNotEmpty) {
          var bid = filteredBids[0];

          String imageUrl = (bid.images != null && bid.images!.isNotEmpty)
              ? bid.images![0]
              : emptyImage;

          return GestureDetector(
            onTap: () {
              Get.to(() => PlaceBidScreen(
                  bid: bid,
                  // addedNotes: null,
                  bidedAmount: null));
            },
            child:
                _buildJobCard(isLoading: false, bid: bid, imageUrl: imageUrl),
          );
          // } else {
          //   return _buildEmptyJobCard();
          // }
        });
  }

  Widget _buildJobCard({
    required bool isLoading,
    BidModelClass? bid,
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
                  Get.delete<NavigationMenuController>();
                  Get.to(() => NavigationMenu(selectedIndex: 1));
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
                // Custom Shimmer Placeholder
                Positioned.fill(
                  child: CustomShimmer(
                    height: height * 0.225,
                    width: double.infinity,
                    borderRadius: 12,
                  ),
                ),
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
                        text: isLoading
                            ? "Loading..."
                            : bid!.junkType?.capitalize ?? 'Unknown Junk',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    MyTextPoppins(
                      text: isLoading
                          ? "Loading location..."
                          : bid!.location?.capitalize ?? '',
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),

              // "Place Bid" Button
              if (!isLoading)
                SizedBox(
                  width: AppSizer.width * 0.38,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.to(() => PlaceBidScreen(
                          bid: bid as BidModelClass,
                          // addedNotes: null,
                          bidedAmount: null));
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),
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
                  Get.toNamed(AppRouter.bids);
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

// Container(
//   margin: const EdgeInsets.symmetric(vertical: 12),
//   padding: const EdgeInsets.all(16),
//   decoration: BoxDecoration(
//     color: Colors.white,
//     borderRadius: BorderRadius.circular(8),
//     boxShadow: [
//       BoxShadow(color: Colors.grey.shade300, blurRadius: 5)
//     ],
//   ),
//   child: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       // Header
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             'Featured Job',
//             style: GoogleFonts.poppins(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           TextButton(
//             onPressed: () {
//               Get.toNamed(AppRouter.bids);
//             },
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
//       // Image
//       controller.isLoading.value
//           ? CustomShimmer(height: 180, width: AppRes.width)
//           : ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 bid.images![0],
//                 height: 180,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),
//
//       const SizedBox(height: 12),
//
//       // Job Info and Place Bid Button in a Row
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Job Details
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MyTextPoppins(
//                   text: bid.junkType ?? 'Unknown Junk',
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 const SizedBox(height: 4),
//                 MyTextPoppins(
//                   text: bid.location ?? '',
//                   color: Colors.grey,
//                   fontSize: 14,
//                 ),
//               ],
//             ),
//           ),
//
//           // "Place Bid" Button
//           OutlinedButton.icon(
//             onPressed: () {
//               Get.toNamed(AppRouter.placeBid, arguments: bid);
//             },
//             icon: SvgPicture.asset('assets/icons/coin_bag.svg'),
//             label: Text(
//               'Place Bid',
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 color: AppColor.mainColor,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             style: OutlinedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 16, vertical: 8),
//               side: BorderSide(color: AppColor.mainColor),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ],
//   ),
// ),
