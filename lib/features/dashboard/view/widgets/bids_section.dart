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

          if (filteredBids.length > 1) {
            var bid = filteredBids[1];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text('Bids',
                //         style: GoogleFonts.poppins(
                //             fontSize: 16, fontWeight: FontWeight.bold)),
                //     TextButton(
                //       onPressed: () {
                //         Get.toNamed(AppRouter.bids);
                //       },
                //       child: Text("View All",
                //           style: TextStyle(
                //             color: AppColor.black,
                //             decoration: TextDecoration.underline,
                //           )),
                //     ),
                //   ],
                // ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRouter.placeBid, arguments: bid);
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
                                  fontWeight: FontWeight.w600),
                            ),
                            MyTextPoppins(
                                text: bid.location?.capitalize ?? '',
                                color: Colors.grey),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Get.toNamed(AppRouter.placeBid, arguments: bid);
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.mainColor),
                          child: Text('Bid Now',
                              style: GoogleFonts.poppins(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          } else {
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
                      text: 'No Bids Available',
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ],
              ),
            );
          }
        });
  }
}
