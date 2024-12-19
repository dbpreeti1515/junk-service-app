import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';

import '../../../../utils/constants/app_colors.dart';

class BidsSection extends StatelessWidget {
  const BidsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Bids',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () {
                Get.toNamed(AppRouter.bids);
              },
              child: Text("View All",
                  style: TextStyle(
                    color: AppColor.black,
                    decoration: TextDecoration.underline,
                  )),
            )
          ],
        ),
        _BidCard(),
        _BidCard(),
        _BidCard(),
      ],
    );
  }
}

class _BidCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 3)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Household Junk',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              Text('Dublin\nBid Deadline : Aug 20, 2024',
                  style: GoogleFonts.poppins(color: Colors.grey)),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Get.toNamed(AppRouter.bids);
            },
            style:
                ElevatedButton.styleFrom(backgroundColor: AppColor.mainColor),
            child: Text('Bid Now',
                style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
