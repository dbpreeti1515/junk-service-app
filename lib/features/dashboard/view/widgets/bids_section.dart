import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';

import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';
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
    final providerId =
        currentUserController.providerModel.value?.authInfo?.userId ?? '';
    return StreamBuilder<List<BidModelClass>>(
      stream: controller.fetchJunkRemovalBids(providerId),
      builder: (context, snapshot) {
        var filteredBids = snapshot.data ?? [];

        if (filteredBids.isEmpty || filteredBids.length == 1) {
          return Container(
            // height: AppSizer.height * 0.15,
            // width: AppSizer.width,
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

        // Remove the 0th index
        filteredBids.removeAt(0);

        // int count = filteredBids.length >= 3 ? 3 : filteredBids.length;

        int count = min(3, filteredBids.length);
        // print("count: $count");
        return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: count,
          itemBuilder: (context, index) {
            var bid = filteredBids[index];

            return GestureDetector(
              onTap: () {
                Get.to(() => PlaceBidScreen(
                    bid: bid,
                    // addedNotes: null,
                    bidedAmount: null));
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
                            text: bid.junkType?.capitalize ?? '',
                            fontSize: 16,
                            maxLines: 1,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(
                          width: AppSizer.width * 0.5,
                          child: MyTextPoppins(
                            text: bid.location?.capitalize ?? '',
                            color: Colors.grey,
                          ),
                        ),
                        MyTextPoppins(
                          text:
                              'Bid Deadline : ${bid.serviceDate?.capitalize ?? ''}',
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Get.to(() => PlaceBidScreen(
                            bid: bid,
                            // addedNotes: null,
                            bidedAmount: null));
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.mainColor),
                      child: Text(
                        'Bid Now',
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
