import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/data/notification/controller/notification_controller.dart';
import 'package:junk_removal_provider/features/bids/controller/placed_bid_controller.dart';
import 'package:junk_removal_provider/features/navigation/controller/navigation_controller.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';
import 'package:junk_removal_provider/utils/constants/app_utils.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../data/models/user_model.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/model/provider_model.dart';
import '../../../dashboard/controller/dashboard_controller.dart';
import '../../../navigation/view/navigation_menu.dart';

class EditBidPriceScreen extends StatefulWidget {
  final MyJobsModel jobs;
  final String? bidedAmount;

  EditBidPriceScreen({super.key, required this.jobs, this.bidedAmount});
  final homeScreenController = DashboardController.instance;

  @override
  State<EditBidPriceScreen> createState() => _EditBidPriceScreenState();
}

class _EditBidPriceScreenState extends State<EditBidPriceScreen> {
  final PlacedBidController controller = Get.put(PlacedBidController());
  final PageController _pageController = PageController();
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  var isLoading = false.obs;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // controller.bidAmountController.text = widget.bidedAmount ?? "";
    controller.setInitialBidAmount(widget.bidedAmount ?? "");
    super.initState();
  }

  double _calculateAverageRating(List<Reviews> reviewsList) {
    if (reviewsList.isEmpty) return 0.0;
    double totalRating = 0;
    for (var review in reviewsList) {
      totalRating += review.rating ?? 0;
    }
    return totalRating / reviewsList.length;
  }

  Future<void> placeBid(BuildContext context) async {
    try {
      final dashboardController = Get.find<DashboardController>();

      String bidAmount = controller.bidAmountController.text.trim();

      if (bidAmount.isEmpty) {
        MySnackBar.showWarning(
          title: "Error",
          message: "Bid amount cannot be empty!",
        );
        return;
      }

      String junkRequestId = widget.jobs.junkRequestId.toString();
      DocumentReference junkRequestRef = FirebaseFirestore.instance
          .collection("junk_requests")
          .doc(junkRequestId);

      DocumentReference myJobsRef =
          FirebaseFirestore.instance.collection("my_jobs").doc(junkRequestId);

      DocumentSnapshot snapshot = await junkRequestRef.get();
      DocumentSnapshot jobSnapshot = await myJobsRef.get();

      // Provider Info
      var providerModel = dashboardController.providerModel.value;

      String formattedTimestamp = AppUtils.formattedCreatedAt();

      String providerId = providerModel?.authInfo?.userId ?? "";

      String companyName = providerModel?.businessInfo?.companyName ?? "";
      String companyLogo = providerModel?.businessInfo?.companyLogo ?? "";
      double ratings = _calculateAverageRating(providerModel?.reviews ?? []);
      double totalRatings = providerModel?.reviews?.length.toDouble() ?? 0.0;

      print("------ RATINGS ${ratings}");

      Map<String, dynamic> newBid = {
        "bidAmount": bidAmount,
        "bidStatus": "Pending",
        "companyName": companyName,
        "companyLogo": companyLogo,
        "providerId": providerId,
        // "notes": notes,
        "junkRequestId": junkRequestId,
        "timestamp": formattedTimestamp,
        "ratings": ratings,
        "compliments": totalRatings,
      };

      if (snapshot.exists && jobSnapshot.exists) {
        await junkRequestRef.update({
          "acceptedBid.bidAmount": bidAmount,
          "acceptedBid.timestamp": formattedTimestamp,
        });

        await myJobsRef.update({
          "acceptedBid.bidAmount": bidAmount,
          "acceptedBid.timestamp": formattedTimestamp,
        });

        // Start to change logic from here
        DocumentReference providerRef = FirebaseFirestore.instance.collection("providers").doc(providerId);

        DocumentSnapshot providerSnapshot = await providerRef.get();
        List<dynamic> acceptedBids = [];

        if (providerSnapshot.exists) {
          var providerData =
              providerSnapshot.data() as Map<String, dynamic>? ?? {};
          if (providerData.containsKey('acceptedBids')) {
            print("yes condition is working -<<<<< providerData.containsKey('acceptedBids') >>>>---");
            acceptedBids = List.from(providerData['acceptedBids']);
          }
        }

        // Check if bid already exists in provider's document
        int existingProviderBidIndex = acceptedBids.indexWhere(
          (bid) => bid['junkRequestId'] == junkRequestId,
        );

        if (existingProviderBidIndex != -1) {
          acceptedBids[existingProviderBidIndex]['bidAmount'] = bidAmount;
          acceptedBids[existingProviderBidIndex]['timestamp'] =
              formattedTimestamp;
        } else {
          acceptedBids.add(newBid);
        }

        // Update provider's document with applied bids
        await providerRef.update({
          "acceptedBids": acceptedBids,
        });

      // till here
        MySnackBar.showSuccess(
            title: "Success",
            message: "Your bid has been updated successfully.");
      } else {
        MySnackBar.showError(
          title: "Error",
          message: "Something Went Wrong.",
        );
        return;
      }


      // Future.delayed(Duration(seconds: 1), () {
      //   Get.back();
      // });
    } catch (e, stack) {
      MySnackBar.showError(
        title: "Error",
        message: "Failed to place the bid. Please try again.",
      );
      print("Error placing bid: $e ----- STACKTRACE $stack");
    }
  }

  @override
  Widget build(BuildContext context) {
    final bid = widget.jobs; // Get the passed bid data
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Stack(children: [
      Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: 'Edit Quote Price',
          showBackButton: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),

              Container(
                height: height * 0.25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: bid.images != null && bid.images!.isNotEmpty
                    ? PageView(
                        controller: _pageController,
                        children: bid.images!.map((imageUrl) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Stack(
                              children: [
                                // Custom Shimmer Placeholder
                                Positioned.fill(
                                  child: CustomShimmer(
                                    height: height * 0.25,
                                    width: double.infinity,
                                    borderRadius: 12,
                                  ),
                                ),
                                Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: height * 0.25,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child;
                                    } else {
                                      return CustomShimmer(
                                        height: height * 0.25,
                                        width: double.infinity,
                                        borderRadius: 12,
                                      );
                                    }
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Center(
                                      child:
                                          Icon(Icons.error, color: Colors.red),
                                    ); // Show error icon if image fails to load
                                  },
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      )
                    : Center(child: Text("No Images Available")),
              ),
              SizedBox(height: height * 0.015),
              // Dot Indicator
              Align(
                alignment: Alignment.center,
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: widget.jobs.images!.length,
                  effect: ExpandingDotsEffect(
                    dotHeight: 8,
                    dotWidth: 8,
                    activeDotColor: AppColor.mainColor,
                    dotColor: Colors.grey,
                  ),
                ),
              ),

              SizedBox(height: height * 0.015),

              _buildSectionTitle("Kind of Junk :"),
              _buildContentText(
                  bid.selectedServices?.join(', ') ?? '', width * 0.9),
              SizedBox(height: 12),
              _buildSectionTitle("Type :"),
              _buildContentText(bid.junkType?.capitalize ?? '', width * 0.9),

              SizedBox(height: 12),
              _buildSectionTitle(
                "Expected amount of junk to be disposed",
              ),

              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoColumn("Volume :", bid.volume ?? '', "cubic yards"),
                  _buildInfoColumn(
                      "Is Equivalent to :", bid.size ?? '', "wheelie bins"),
                ],
              ),

              SizedBox(height: 12),
              _buildSectionTitle("Description :"),
              _buildContentText(
                  bid.description?.capitalizeFirst ?? '', width * 0.9),

              SizedBox(height: 12),
              _buildSectionTitle("Special Instructions :"),
              _buildContentText(
                  bid.instructions?.capitalizeFirst ?? '', width * 0.9),
              SizedBox(height: 12),
              _buildDateTimeField("Service Date :", bid.serviceDate ?? ""),

              SizedBox(height: 12),
              _buildSectionTitle("Location :"),
              _buildLocationField(bid.location?.capitalize ?? ''),

              SizedBox(height: height * 0.015),

              // Bid Amount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() => buildInfoTile(
                          "Company Share", controller.companyShare.value)),
                      Obx(() => buildInfoTile(
                          "Credit Card Fee", controller.creditCardFee.value)),
                      Obx(() => buildInfoTile(
                          "Your Share", controller.yourShare.value,
                          isBold: true)),
                    ],
                  ),
                  SizedBox(
                    width: width * 0.4,
                    child: TextField(
                      controller: controller.bidAmountController,
                      // readOnly: widget.addedNotes != null,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Enter your Quote",
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                        prefixText: "€ ",
                        prefixStyle: TextStyle(color: Colors.black),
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
                    icon: SvgPicture.asset(AppImages.cancelIcon),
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
                      await placeBid(context);
                      isLoading.value = false;
                    },
                    icon: SvgPicture.asset('assets/icons/place_bid.svg'),
                    label: Text(
                      'Update Quote',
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
                ),
              ),
            )
          : const SizedBox()),
    ]);
  }

  Widget _buildSectionTitle(String title) {
    return MyTextPoppins(
      text: title,
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: Colors.black,
    );
  }

  Widget _buildContentText(String content, double? width) {
    return Container(
      width: width,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: MyTextPoppins(
        text: content,
        fontSize: 14,
        color: Colors.black,
        height: 1.5,
      ),
    );
  }

  Widget _buildInfoColumn(String title, String value, String unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(title),
        Row(
          children: [
            _buildContentText(value, null),
            SizedBox(width: 4),
            MyTextPoppins(text: unit, fontSize: 12, color: Colors.black54),
          ],
        ),
      ],
    );
  }

  Widget _buildDateTimeField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(label),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: MyTextPoppins(
            text: value,
            fontSize: 14,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildLocationField(String address) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppImages.locationIcon, width: 20, height: 20),
          SizedBox(width: 8),
          Expanded(
            child: MyTextPoppins(
              text: address,
              fontSize: 14,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInfoTile(String title, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyTextPoppins(text: "$title :", fontSize: 14),
          Text(
            "€${value.toStringAsFixed(2)}",
            style: TextStyle(
                fontSize: 14,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }
}
