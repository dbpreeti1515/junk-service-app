import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/features/bids/view/skip_flow/placed_skip_bid.dart'; 
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../auth/model/provider_model.dart';
import '../../../dashboard/controller/dashboard_controller.dart';
import '../../controller/bid_screen_controller.dart';
import '../widgets/bid_card.dart';
import '../widgets/toggle_widget.dart';

class ApplyBids extends StatefulWidget {
  const ApplyBids({super.key});

  @override
  State<ApplyBids> createState() => _ApplyBidsState();
}

class _ApplyBidsState extends State<ApplyBids> {
  final BidScreenController controller = Get.put(BidScreenController());
  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Applied Quotes",
        showBackButton: true,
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
                      onToggle: (value) => controller.showSkipDetails.value = value,
                      firstOptionText: 'Junk Removal',
                      secondOptionText: 'Skip Hire',
                    );
                  }
                ),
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
    );
  }

  // Junk Removal List
  Widget _buildJunkRemovalList() {
    final dashboardController = Get.find<DashboardController>();
    String providerId =
        dashboardController.providerModel.value?.authInfo?.userId ?? "";

    return StreamBuilder<QuerySnapshot>(
      stream:
          FirebaseFirestore.instance.collection('junk_requests').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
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
                  text: "No Quotes Placed Yet",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ],
            ),
          );
        }

        List<BidModelClass> junkRequests = snapshot.data!.docs
            .map((doc) {
              final Map<String, dynamic>? data =
                  doc.data() as Map<String, dynamic>?;

              if (data == null) return null;

              return BidModelClass.fromJson(data, doc.id);
            })
            .whereType<BidModelClass>()
            .toList();

        // ✅ Filtering bids based on provider placement and request status
        List<BidModelClass> providerBids = junkRequests.where((junkRequest) {
          bool hasPlacedBid = junkRequest.placedBids.isNotEmpty &&
              junkRequest.placedBids
                  .any((bid) => bid['providerId'] == providerId);

          bool isPending = junkRequest.status == "pending";
          bool isAccepted = junkRequest.status == "accepted";

          // ✅ Handle accepted bids
          bool isBidAccepted = false;
          if (junkRequest.acceptedBid != null &&
              junkRequest.acceptedBid!.isNotEmpty) {
            String? acceptedProviderId = junkRequest.acceptedBid?['providerId'];
            if (acceptedProviderId == providerId) {
              isBidAccepted = true; // Don't show this bid
            }
          }

          return hasPlacedBid && (isPending || (isAccepted && !isBidAccepted));
        }).toList();

        if (providerBids.isEmpty) {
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
                  text: "No Quotes Placed Yet",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: providerBids.length,
          itemBuilder: (context, index) {
            var bidRequest = providerBids[index];

            // ✅ Extracting provider's specific bid
            var providerBid = bidRequest.placedBids.firstWhere(
              (bid) => bid['providerId'] == providerId,
              orElse: () => {}, // If no bid is found, return an empty map
            );

            if (providerBid.isEmpty) {
              return SizedBox(); // No bid found for this provider
            }

            // ✅ Determine bid status based on conditions
            String bidStatus = "Pending"; // Default

            if (bidRequest.status == "accepted" &&
                bidRequest.acceptedBid != null &&
                bidRequest.acceptedBid!['providerId'] != providerId) {
              bidStatus = "Rejected";
            }

            return GestureDetector(
              onTap: () {
                Get.to(() => PlaceBidScreen(
                    bid: bidRequest,
                    // addedNotes: providerBid['notes'],
                    bidedAmount: providerBid['bidAmount'],
                    origin: 'home'));
              },
              child: ApplyBidCard(
                bidStatus: bidStatus,
                iconPath: 'assets/icons/furniture_icon.svg',
                title: bidRequest.junkType?.capitalize ?? 'Unknown Junk',
                bidAmount: providerBid['bidAmount'] ?? 'Unknown Amount',
                customerName: bidRequest.userName?.capitalize ?? 'Unknown User',
                location: bidRequest.location?.capitalize ?? 'Unknown Location',
                description:
                    bidRequest.description?.capitalizeFirst ?? 'No Description',
                date: bidRequest.serviceDate ?? 'Unknown Date',
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSkipHireList() {
    final dashboardController = Get.find<DashboardController>();
    String providerId =
        dashboardController.providerModel.value?.authInfo?.userId ?? "";

    return StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance.collection('skipRequests').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Skip Requests Found"));
          }

          List<SkipModelClass> skipRequests = snapshot.data!.docs
              .map((doc) {
                final Map<String, dynamic>? data =
                    doc.data() as Map<String, dynamic>?;

                if (data == null) return null;

                return SkipModelClass.fromJson(data, doc.id);
              })
              .whereType<SkipModelClass>()
              .toList();

          // ✅ Filtering bids based on provider placement and request status
          List<SkipModelClass> providerBids = skipRequests.where((junkRequest) {
            bool hasPlacedBid = junkRequest.placedBids.isNotEmpty &&
                junkRequest.placedBids
                    .any((bid) => bid['providerId'] == providerId);

            bool isPending = junkRequest.status == "pending";
            bool isAccepted = junkRequest.status == "accepted";

            // ✅ Handle accepted bids
            bool isBidAccepted = false;
            if (junkRequest.acceptedBid != null &&
                junkRequest.acceptedBid!.providerId != null) {
              String? acceptedProviderId =
                  junkRequest.acceptedBid!.providerId;
              if (acceptedProviderId == providerId) {
                isBidAccepted = true; // Don't show this bid
              }
            }

            return hasPlacedBid &&
                (isPending || (isAccepted && !isBidAccepted));
          }).toList();

          if (providerBids.isEmpty) {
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
                    text: "No Skip Quotes Placed Yet",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: providerBids.length,
            itemBuilder: (context, index) {
              var bidRequest = providerBids[index];

              // ✅ Extracting provider's specific bid
              var providerBid = bidRequest.placedBids.firstWhere(
                (bid) => bid['providerId'] == providerId,
                orElse: () => {}, // If no bid is found, return an empty map
              );

              if (providerBid.isEmpty) {
                return SizedBox(); // No bid found for this provider
              }

              // ✅ Determine bid status based on conditions
              String bidStatus = "Pending"; // Default

              if (bidRequest.status == "accepted" &&
                  bidRequest.acceptedBid != null &&
                  bidRequest.acceptedBid!.providerId != providerId) {
                bidStatus = "Rejected";
              }

              return GestureDetector(
                onTap: () {
                  Get.to(() => PlacedSkipBid(skip: bidRequest, bidedAmount: providerBid['bidAmount'], origin: 'home'));
                },
                child: ApplyBidCard(
                  bidStatus: bidStatus,
                  iconPath: 'assets/icons/furniture_icon.svg',
                  title: bidRequest.junkType?.capitalize ?? 'Unknown Junk',
                  bidAmount: providerBid['bidAmount'] ?? 'Unknown Amount',
                  customerName: bidRequest.name?.capitalize ?? 'Unknown User',
                  location:
                      bidRequest.address?.capitalize ?? 'Unknown Location',
                  description: bidRequest.instruction?.capitalizeFirst ??
                      'No Description',
                  date: bidRequest.serviceDate ?? 'Unknown Date',
                ),
              );
            },
          );
        });
  }

//   final skipRequests =
//       currentUserController.providerModel.value?.skipRequests ?? [];
//   return skipRequests.isEmpty
//       ? const Center(
//       child: MyTextPoppins(text: 'No Skip Hire Requests Accepted'))
//       : ListView.builder(
//     padding: const EdgeInsets.all(10),
//     itemCount: skipRequests.length,
//     itemBuilder: (context, index) {
//       final skipData = skipRequests[index];
//       return JobCard(
//         isSkip: true,
//         iconPath: ('assets/icons/shed.svg'),
//         title: skipData.skipSize ?? 'Unknown Skip',
//         customerName: skipData.name?.capitalize ?? 'Unknown Skip',
//         location: skipData.address?.capitalizeFirst ?? 'Unknown Skip',
//         date: skipData.serviceDate ?? 'Unknown Skip',
//         price: skipData.price ?? 'Unknown Skip',
//         primaryButtonText: 'Cancel',
//         secondaryButtonText: 'Job Completed',
//         secondaryButtonIconPath: 'assets/icons/accept_bid.svg',
//         onComplete: () {
//           // showModalBottomSheet(
//           //     context: context,
//           //     builder: (context) {
//           //       return CustomBottomSheet(
//           //         title:
//           //         "You are about to accept ${skipData.name}'s skip hire request for ${skipData.price}.\n Do you want to proceed?",
//           //         showButton: true,
//           //         otherButtonText: "Cancel",
//           //         buttonText: "Accept",
//           //         onButtonPressed: () {},
//           //         showCrossButton: true,
//           //         height: AppSizer.height * 0.3,
//           //         autoClose: false,
//           //       );
//           //     });
//         },
//       );
//     },
//   );
// }
}
