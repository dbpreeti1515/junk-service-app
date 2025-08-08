import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/features/bids/controller/bid_screen_controller.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../auth/model/provider_model.dart';
import '../skip_flow/placed_skip_bid.dart';
import '../widgets/bid_card.dart';
import '../widgets/toggle_widget.dart';

class BidsScreen extends StatefulWidget {
  const BidsScreen({super.key});

  @override
  State<BidsScreen> createState() => _BidsScreenState();
}

class _BidsScreenState extends State<BidsScreen> {
  final BidScreenController controller = Get.put(BidScreenController());
  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    String providerId =
        currentUserController.providerModel.value?.authInfo?.userId ?? ""; //

    // print("------------""Logged-in Provider ID: ${providerId2}""");

    return Scaffold(
      appBar: CustomAppBar(
        title: "Quotes",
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
                Obx(() {
                  return ToggleWidget(
                    isFirstOptionSelected: controller.showSkipDetails.value,
                    onToggle: (value) =>
                        controller.showSkipDetails.value = value,
                    firstOptionText: 'Junk Removal',
                    secondOptionText: 'Skip Hire',
                  );
                }),
              ],
            ),
          ),
          Obx(() {
            return Expanded(
              child: controller.showSkipDetails.value
                  ? _buildJunkRemovalList(providerId)
                  : _buildSkipHireList(providerId),
            );
          })
        ],
      ),
      // bottomNavigationBar: CustomBottomNavBar(),
    );
  }

  // Junk Removal List
  // ✅ Junk Removal List (with filtering)
  // Widget _buildJunkRemovalList() {
  // String providerId =
  //     currentUserController.providerModel.value?.authInfo?.userId ?? "";
  // print("Logged-in Provider ID: $providerId");
  // print('~~~~~${currentUserController.providerModel.value?.skipRequests?.length}');
  //
  // return StreamBuilder<QuerySnapshot>(
  //   stream:
  //       FirebaseFirestore.instance.collection('junk_requests').snapshots(),
  //   builder: (context, snapshot) {
  //     if (snapshot.connectionState == ConnectionState.waiting) {
  //       return const Center(child: CircularProgressIndicator());
  //     }
  //     if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
  //       return const Center(child: Text("No Junk Removal Requests Found"));
  //     }
  //
  //     var junkRemovalBids = snapshot.data!.docs.map((doc) {
  //       return BidModelClass.fromJson(
  //           doc.data() as Map<String, dynamic>, doc.id);
  //     }).toList();

  //     print("Total Bids Found: ${junkRemovalBids.length}"); // ✅ Debugging
  //
  //     // ✅ Filter bids based on conditions
  //     var filteredBids = junkRemovalBids.where((bid) {
  //       bool alreadyBid =
  //           bid.placedBids.any((b) => b['providerId'] == providerId) ?? false;
  //       bool bidAccepted = bid.acceptedBid != null &&
  //           bid.acceptedBid!['providerId'] != null &&
  //           bid.acceptedBid!['providerId'] != providerId;
  //       bool bidStatusAccepted =
  //           bid.status?.toLowerCase() == "accepted"; // Ensure lowercase check
  //
  //       // print("Bid ID: ${bid.id}, Status: ${bid.status}"); // ✅ Debugging
  //
  //       return !alreadyBid && !bidAccepted && !bidStatusAccepted;
  //     }).toList();
  //
  //     print("Filtered Bids Remaining: ${filteredBids.length}"); // ✅ Debugging

  Widget _buildJunkRemovalList(String providerId) {
    return StreamBuilder<List<BidModelClass>>(
      stream: controller.fetchJunkRemovalBids(providerId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ListView.builder(
            itemCount: 2,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomShimmer(
                height: AppSizer.height * 0.275,
                width: AppSizer.width * 0.95,
                borderRadius: 12,
              ),
            ),
          );
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  CupertinoIcons.trash_circle_fill,
                  size: 50,
                  color: Colors.grey,
                ),
                MyTextPoppins(
                  text: "No Junk requests available",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ],
            ),
          );
        }

        var filteredBids = snapshot.data ?? [];

        return ListView.builder(
          padding: const EdgeInsets.all(14),
          itemCount: filteredBids.length,
          itemBuilder: (context, index) {
            var bid = filteredBids[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaceBidScreen(
                      bid: bid, bidedAmount: null,
                      // addedNotes: null
                    ),
                  ),
                );
              },
              child: BidCard(
                iconPath: 'assets/icons/furniture_icon.svg',
                title: bid.junkType?.capitalize ?? 'Unknown Junk',
                customerName: bid.userName?.capitalize ?? 'Unknown User',
                location: bid.location?.capitalize ?? 'Unknown Location',
                description: bid.description?.capitalize ?? 'No Description',
                date: bid.serviceDate ?? 'Unknown Date',
                primaryButtonText: 'Cancel',
                secondaryButtonText: 'Place Quote',
                secondaryButtonIconPath: 'assets/icons/place_bid.svg',
                onSecondaryButtonPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlaceBidScreen(
                          bid: bid,
                          // addedNotes: null,
                          bidedAmount: null),
                    ),
                  );
                },

                onPressCancel: (){},
              ),
            );
          },
        );
      },
    );
  }

  // Skip Hire List
  Widget _buildSkipHireList(String providerId) {
    return StreamBuilder<List<SkipModelClass>>(
        stream: controller.fetchSkipRequests(providerId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomShimmer(
                  height: AppSizer.height * 0.275,
                  width: AppSizer.width * 0.95,
                  borderRadius: 12,
                ),
              ),
            );
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.trash_circle_fill,
                    size: 50,
                    color: Colors.grey,
                  ),
                  MyTextPoppins(
                    text: "No Skip requests available",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ],
              ),
            );
          }

          var filteredBids = snapshot.data ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: filteredBids.length,
            itemBuilder: (context, index) {
              var skipData = filteredBids[index];
              print('Skip Data: $skipData');
              return GestureDetector(
                onTap: () {
                  Get.to(() => PlacedSkipBid(
                      skip: skipData,
                      // addedNotes: null,
                      bidedAmount: null));
                },
                child: BidCard(
                  isSkip: true,
                  iconPath: ('assets/icons/shed.svg'),
                  title: skipData.skipSize?.capitalize ?? '',
                  customerName: skipData.name?.capitalize ?? '',
                  location: skipData.address?.capitalize ?? '',
                  date: skipData.serviceDate ?? '',
                  description: skipData.instruction?.capitalizeFirst,
                  // price: "${skipData.price}" ?? '',
                  primaryButtonText: 'Cancel',
                  secondaryButtonText: 'Place Quote',
                  secondaryButtonIconPath: 'assets/icons/accept_bid.svg',
                  onSecondaryButtonPressed: () {
                    Get.to(() => PlacedSkipBid(
                        skip: skipData,
                        // addedNotes: null,
                        bidedAmount: null));
                  },

                  // on pressing cancel button
                    onPressCancel: () {}
                ),
              );
            },
          );
        });
  }
}
