import 'dart:math'; 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/bids/view/skip_flow/placed_skip_bid.dart';
import 'package:junk_removal_provider/utils/constants/app_shimmer.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart'; 
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../bids/controller/bid_screen_controller.dart';
import '../../../bids/view/screen/place_bid_screen.dart';

class BidsSection extends StatefulWidget {
  const BidsSection({super.key});

  @override
  State<BidsSection> createState() => _BidsSectionState();
}

class _BidsSectionState extends State<BidsSection> {
  final BidScreenController controller = Get.put(BidScreenController());
  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    var provider = currentUserController.providerModel.value;

    return Obx(() {
      final selection =
          controller.getDashboardBidSelection(provider?.serviceType);
      final bids = selection.remaining;

      if (selection.isLoading) {
        return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 2,
          itemBuilder: (context, index) => Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(color: Colors.grey.shade300, blurRadius: 3)
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomShimmer(
                  height: 18,
                  width: AppSizer.width * 0.4,
                  borderRadius: 8,
                ),
                const SizedBox(height: 8),
                CustomShimmer(
                  height: 16,
                  width: AppSizer.width * 0.3,
                  borderRadius: 8,
                ),
                const SizedBox(height: 8),
                CustomShimmer(
                  height: 16,
                  width: AppSizer.width * 0.35,
                  borderRadius: 8,
                ),
              ],
            ),
          ),
        );
      }

      if (bids.isEmpty) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(color: Colors.grey.shade300, blurRadius: 3)
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyTextPoppins(
                  text: 'No More Quotes Available',
                  fontSize: 15,
                  fontWeight: FontWeight.w600),
            ],
          ),
        );
      }

      int count = min(3, bids.length);
      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: count,
        itemBuilder: (context, index) {
          final bidItem = bids[index];
          return GestureDetector(
            onTap: () {
              if (bidItem.isSkip) {
                final skip = bidItem.skipBid!;
                Get.to(() => PlacedSkipBid(
                    skip: skip,
                    // addedNotes: null,
                    bidedAmount: null,
                    origin: 'home'));
              } else {
                final junk = bidItem.junkBid!;
                Get.to(() => PlaceBidScreen(
                    bid: junk,
                    // addedNotes: null,
                    bidedAmount: null,
                    origin: 'home'));
              }
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, blurRadius: 3)
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: AppSizer.width * 0.5,
                        child: MyTextPoppins(
                          text: bidItem.isSkip
                              ? bidItem.skipBid?.skipSize?.capitalize ?? ''
                              : bidItem.junkBid?.junkType?.capitalize ?? '',
                          fontSize: 16,
                          maxLines: 1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(
                        width: AppSizer.width * 0.5,
                        child: MyTextPoppins(
                          text: bidItem.isSkip
                              ? bidItem.skipBid?.address?.capitalize ?? ''
                              : bidItem.junkBid?.location?.capitalize ?? '',
                          color: Colors.grey,
                        ),
                      ),
                      MyTextPoppins(
                        text: 'Bid Deadline : ${bidItem.isSkip ? bidItem.skipBid?.serviceDate ?? '' : bidItem.junkBid?.serviceDate?.capitalize ?? ''}',
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (bidItem.isSkip) {
                        final skip = bidItem.skipBid!;
                        Get.to(() => PlacedSkipBid(   
                            skip: skip,
                            // addedNotes: null,
                            bidedAmount: null,
                            origin: 'home'));
                      } else {
                        final junk = bidItem.junkBid!;
                        Get.to(() => PlaceBidScreen(
                            bid: junk,
                            // addedNotes: null,
                            bidedAmount: null,
                            origin: 'home'));
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.mainColor),
                    child: Text(
                      'Quote Now',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
