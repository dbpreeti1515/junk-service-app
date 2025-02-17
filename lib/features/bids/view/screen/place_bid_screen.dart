import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';
import '../../../dashboard/controller/dashboard_controller.dart';
import '../widgets/bid_place_bottom_sheet.dart';

class PlaceBidScreen extends StatefulWidget {
  final BidModelClass bid;

  PlaceBidScreen({super.key, required this.bid});
  final homeScreenController = DashboardController.instance;

  @override
  State<PlaceBidScreen> createState() => _PlaceBidScreenState();
}

class _PlaceBidScreenState extends State<PlaceBidScreen> {
  // Controllers for Bid Amount and Notes
  TextEditingController bidAmountController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  var isLoading = false.obs;

  Future<void> placeBid(BuildContext context) async {
    try {
      final dashboardController = Get.find<DashboardController>();

      if (dashboardController.providerModel.value == null) {
        Get.snackbar(
          "Error",
          "Provider data not found!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      String bidAmount = bidAmountController.text.trim();
      String notes = notesController.text.trim();

      if (bidAmount.isEmpty || notes.isEmpty) {
        Get.snackbar(
          "Error",
          "Bid amount and notes cannot be empty!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      String junkRequestId = widget.bid.junkRequestId.toString();
      DocumentReference junkRequestRef = FirebaseFirestore.instance
          .collection("junk_requests")
          .doc(junkRequestId);

      DocumentSnapshot snapshot = await junkRequestRef.get();

      // Provider Info
      String providerId =
          dashboardController.providerModel.value!.authInfo?.userId ?? "";
      String companyName = dashboardController.companyName.value;

      Map<String, dynamic> newBid = {
        "bidAmount": bidAmount,
        "bidStatus": "Pending",
        "companyName": companyName,
        "providerId": providerId,
        "notes": notes,
        "junkRequestId":
            junkRequestId, // Add junk request ID for provider tracking
        "timestamp": DateTime.now(), // Add timestamp for sorting
      };

      if (snapshot.exists) {
        List<dynamic> placedBids = [];

        var data = snapshot.data() as Map<String, dynamic>? ?? {};
        if (data.containsKey('placedBids')) {
          placedBids = List.from(data['placedBids']);
        }

        int existingBidIndex = placedBids.indexWhere(
          (bid) => bid['providerId'] == providerId,
        );

        if (existingBidIndex != -1) {
          placedBids[existingBidIndex] = newBid;
        } else {
          placedBids.add(newBid);
        }

        // Update junk request with new bid
        await junkRequestRef
            .set({"placedBids": placedBids}, SetOptions(merge: true));

        // ✅ Save bid in provider's document
        DocumentReference providerRef =
            FirebaseFirestore.instance.collection("providers").doc(providerId);

        DocumentSnapshot providerSnapshot = await providerRef.get();
        List<dynamic> appliedBids = [];

        if (providerSnapshot.exists) {
          var providerData =
              providerSnapshot.data() as Map<String, dynamic>? ?? {};
          if (providerData.containsKey('appliedBids')) {
            appliedBids = List.from(providerData['appliedBids']);
          }
        }

        // Check if bid already exists in provider's document
        int existingProviderBidIndex = appliedBids.indexWhere(
          (bid) => bid['junkRequestId'] == junkRequestId,
        );

        if (existingProviderBidIndex != -1) {
          appliedBids[existingProviderBidIndex] =
              newBid; // Update bid in provider collection
        } else {
          appliedBids.add(newBid);
        }

        // Update provider's document with applied bids
        await providerRef
            .set({"appliedBids": appliedBids}, SetOptions(merge: true));

        Get.snackbar(
          "Success",
          existingBidIndex != -1
              ? "Your bid has been updated successfully."
              : "Your bid has been placed successfully.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          "The junk request does not exist.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Show confirmation bottom sheet
      showBidPlacedBottomSheet(context);
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to place the bid. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("Error placing bid: $e");
    }
  }

  void showBidPlacedBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BidPlacedBottomSheet(),
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (Get.isBottomSheetOpen ?? false) {
        Get.back(); // Close the bottom sheet
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bid = widget.bid; // Get the passed bid data
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(children: [
      Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: 'Place Your Bid',
          showBackButton: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),

              // Image Slider (if images exist)
              Container(
                height: height * 0.25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[300],
                ),
                child: bid.images != null && bid.images!.isNotEmpty
                    ? PageView(
                        children: bid.images!.map((imageUrl) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                            ),
                          );
                        }).toList(),
                      )
                    : Center(child: Text("No Images Available")),
              ),
              SizedBox(height: height * 0.015),

              // Information Section
              _buildInfoText("Kind of Junk", bid.junkType ?? "N/A"),
              _buildInfoText("Type", bid.selectedServices?.join(", ") ?? "N/A"),
              _buildInfoText("Expected amount of junk to be disposed",
                  "Volume: ${bid.volume ?? 'N/A'} cubic yards, Size: ${bid.size ?? 'N/A'}"),

              // Description
              _buildInfoSection("Description", bid.description ?? "N/A"),

              // Special Instructions
              _buildInfoSection("Special Instructions",
                  bid.instructions ?? "No special instructions."),

              // Service Date Picker
              _buildInfoText("Service Date", bid.serviceDate ?? "N/A"),

              // Service Time
              _buildInfoText("Service Time",
                  "${bid.serviceStartTime} - ${bid.serviceEndTime}"),

              // Location
              _buildInfoText("Location", bid.location ?? "N/A"),

              // Notes
              _buildInputField(
                  "Add Notes", "Add notes here...", notesController),

              SizedBox(height: height * 0.015),

              // Bid Amount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildText("Your share :", "€96.65"),
                      _buildText("D-Clutter share :", "€25.57"),
                      _buildText("Credit card fees :", "€2.78"),
                    ],
                  ),
                  SizedBox(
                    width: width * 0.4,
                    child: TextField(
                      controller: bidAmountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Enter your Bid",
                        prefixText: "€ ",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => Get.back(),
                    icon: SvgPicture.asset('assets/icons/cancel_icon.svg'),
                    label: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColor.mainColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColor.mainColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 30),
                  OutlinedButton.icon(
                    onPressed: () async {
                      isLoading.value = true;
                      await placeBid(context); // Place the bid
                      isLoading.value = false;
                    },
                    icon: SvgPicture.asset('assets/icons/place_bid.svg'),
                    label: Text(
                      'Place Bid',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColor.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColor.mainColor,
                      side: BorderSide(color: AppColor.mainColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
      Obx(() => isLoading.value
          ? Container(
              width: width,
              height: height,
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColor.mainColor,
                  // strokeWidth: width * 0.0025,
                ),
              ),
            )
          : const SizedBox()),
    ]);
  }

  Widget _buildInfoText(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 5),
          Text(
            content,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              content,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(
      String label, String hintText, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: hintText,
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildText(String label, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(label,
              style:
                  GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
          SizedBox(width: 8),
          Text(amount,
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
