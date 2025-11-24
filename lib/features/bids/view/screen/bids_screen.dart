import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/features/bids/controller/bid_screen_controller.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart'; 
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../skip_flow/placed_skip_bid.dart';
import '../widgets/bid_card.dart';
import '../widgets/toggle_widget.dart';

class BidsScreen extends StatefulWidget {
  final String? origin;
  const BidsScreen({super.key, this.origin});

  @override
  State<BidsScreen> createState() => _BidsScreenState();
}

class _BidsScreenState extends State<BidsScreen> {
  final BidScreenController controller = Get.put(BidScreenController());
  final CurrentUserController currentUserController = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchBids();
    });
  }

  void _fetchBids() {
    var provider = currentUserController.providerModel.value;
    String providerId = provider?.authInfo?.userId ?? "";
    if (providerId.isNotEmpty) {
      if (provider?.serviceType == "Both") {
        controller.fetchAllBids(providerId);
      } else if (provider?.serviceType == "Junk Removal") {
        controller.fetchJunkRemovalBids(providerId);
      } else if (provider?.serviceType == "Skip Hire") {
        controller.fetchSkipRequests(providerId);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var provider = currentUserController.providerModel.value;
    String providerId = provider?.authInfo?.userId ?? "";

    // print("------------""Logged-in Provider ID: ${providerId2}""");

    return RefreshIndicator(
      color: AppColor.mainColor,
      backgroundColor: Colors.white,
      onRefresh: () async {
        await controller.fetchJunkRemovalBids(providerId);
        await controller.fetchSkipRequests(providerId);
      },
      child: Scaffold(
          appBar: CustomAppBar(
            title: "Quotes",
            showBackButton: widget.origin == 'featuredJob' ? true : false,
          ),
          body: provider?.serviceType == "Both"
              ? Column(
                  children: [
                    // Custom Tab Bar Replacement
                    Container(
                      margin: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Obx(() {
                            return ToggleWidget(
                              isFirstOptionSelected:
                                  controller.showSkipDetails.value,
                              onToggle: (value) async {
                                controller.showSkipDetails.value = value; 
                                if (value) {
                                  controller.fetchSkipRequests(providerId);
                                } else {
                                  controller.fetchJunkRemovalBids(providerId);
                                }
                              } ,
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
                )
              : Column(
                  children: [
                    MyTextPoppins(
                        text: provider?.serviceType == "Junk Removal"
                            ? 'Junk Removal'
                            : "Skip Hire",
                        color: AppColor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                    Obx(() {
                      return Expanded(
                          child: provider?.serviceType == "Junk Removal"
                              ? _buildJunkRemovalList(providerId)
                              : _buildSkipHireList(providerId));
                    }),
                  ],
                )),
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
    final BidScreenController bidScreenController =
        Get.find<BidScreenController>();
    var provider = currentUserController.providerModel.value;
    String providerId = provider?.authInfo?.userId ?? "";
    return Obx(() {
      if (controller.isJunkRemovalLoading.value) {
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

      if (controller.junkRemovalBids.isEmpty) {
        return RefreshIndicator(
          color: AppColor.mainColor,
          backgroundColor: Colors.white,
          onRefresh: () async {
            await bidScreenController.fetchJunkRemovalBids(providerId);
            await bidScreenController.fetchSkipRequests(providerId);
          },
          child: SingleChildScrollView(
            child: Container(
              width: AppSizer.width * 0.9,
              height: AppSizer.height * 0.65,
              // color: Colors.amber,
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
            ),
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: controller.junkRemovalBids.length,
        itemBuilder: (context, index) {
          var bid = controller.junkRemovalBids[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PlaceBidScreen(
                      bid: bid,
                      bidedAmount: null,
                      // addedNotes: null
                      origin: 'bids'),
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
                        bidedAmount: null,
                        origin: 'bids'),
                  ),
                );
              },
              onPressCancel: () {},
            ),
          );
        },
      );
    });
  }

  // Skip Hire List
  Widget _buildSkipHireList(String providerId) {
    return Obx(() {
      if (controller.isSkipLoading.value) {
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

      if (controller.skipRequests.isEmpty) {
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

      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.skipRequests.length,
        itemBuilder: (context, index) {
          var skipData = controller.skipRequests[index];
          print('Skip Data: $skipData');
          return GestureDetector(
            onTap: () {
              Get.to(() => PlacedSkipBid(
                  skip: skipData,
                  // addedNotes: null,
                  bidedAmount: null,
                  origin: 'bids'));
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
                eircode: skipData.eircode,
                primaryButtonText: 'Cancel',
                secondaryButtonText: 'Place Quote',
                secondaryButtonIconPath: 'assets/icons/accept_bid.svg',
                onSecondaryButtonPressed: () {
                  Get.to(() => PlacedSkipBid(
                      skip: skipData,
                      // addedNotes: null,
                      bidedAmount: null,
                      origin: 'bids'));
                },

                // on pressing cancel button
                onPressCancel: () {}),
          );
        },
      );
    });
  }
}
