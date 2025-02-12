import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/controller/bid_screen_controller.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/features/dashboard/controller/dashboard_controller.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';
import '../../model/static_data/bid_sample_data.dart';
import '../widgets/bid_card.dart';
import '../widgets/toggle_widget.dart';

class BidsScreen extends StatefulWidget {
  const BidsScreen({super.key});

  @override
  State<BidsScreen> createState() => _BidsScreenState();
}

class _BidsScreenState extends State<BidsScreen> {
  final BidScreenController controller = Get.put(BidScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Bids",
        showBackButton: false,
      ),
      body: Column(
        children: [
          // Custom Tab Bar Replacement
          Container(
            margin: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ToggleWidget(controller: controller),
              ],
            ),
          ),
          Obx(() {
            return Expanded(
              child: controller.showSkipDetails.value
                  ? _buildJunkRemovalList()
                  : _buildSkipHireList(),
            );
          })
        ],
      ),
      // bottomNavigationBar: CustomBottomNavBar(),
    );
  }

  // Junk Removal List
  // ✅ Junk Removal List (with filtering)
  Widget _buildJunkRemovalList() {
    final dashboardController = Get.find<DashboardController>();
    String providerId = dashboardController.providerModel.value?.authInfo?.userId ?? "";

    print("Logged-in Provider ID: $providerId"); // ✅ Debugging

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('junk_requests').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No Junk Removal Requests Found"));
        }

        var junkRemovalBids = snapshot.data!.docs.map((doc) {
          return BidModelClass.fromJson(doc.data() as Map<String, dynamic>, doc.id);
        }).toList();

        print("Total Bids Found: ${junkRemovalBids.length}"); // ✅ Debugging

        // ✅ Filter bids based on conditions
        var filteredBids = junkRemovalBids.where((bid) {
          bool alreadyBid = bid.placedBids?.any((b) => b['providerId'] == providerId) ?? false;
          bool bidAccepted = bid.acceptedBid != null && bid.acceptedBid!['providerId'] != null && bid.acceptedBid!['providerId'] != providerId;
          bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted"; // Ensure lowercase check

          // print("Bid ID: ${bid.id}, Status: ${bid.status}"); // ✅ Debugging

          return !alreadyBid && !bidAccepted && !bidStatusAccepted;
        }).toList();

        print("Filtered Bids Remaining: ${filteredBids.length}"); // ✅ Debugging

        if (filteredBids.isEmpty) {
          return const Center(child: Text("No Available Bids"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredBids.length,
          itemBuilder: (context, index) {
            var bid = filteredBids[index];
            return BidCard(
              iconPath: 'assets/icons/furniture_icon.svg',
              title: bid.junkType ?? 'Unknown Junk',
              customerName: bid.userName ?? 'Unknown User',
              location: bid.location ?? 'Unknown Location',
              description: bid.description ?? 'No Description',
              date: bid.serviceDate ?? 'Unknown Date',
              primaryButtonText: 'Cancel',
              secondaryButtonText: 'Place Bid',
              secondaryButtonIconPath: 'assets/icons/place_bid.svg',
              onSecondaryButtonPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaceBidScreen(bid: bid),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: skipHireBids.length,
      itemBuilder: (context, index) {
        final bid = skipHireBids[index];
        return BidCard(
          iconPath: ('assets/icons/shed.svg'),
          title: bid['title']!,
          customerName: bid['customerName']!,
          location: bid['location']!,
          description: bid['description']!,
          date: bid['date']!,
          primaryButtonText: 'Cancel',
          secondaryButtonText: 'Accept Skip',
          secondaryButtonIconPath:
              'assets/icons/accept_bid.svg', // SVG for secondary button
          onSecondaryButtonPressed: () {
            // Navigate to PlaceBidScreen with selected bid
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => PlaceBidScreen(bid: bid),
            //   ),
            // );
          },
        );
      },
    );
  }
}
