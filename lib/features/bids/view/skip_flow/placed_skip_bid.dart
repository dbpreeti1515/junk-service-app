import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/bids/controller/placed_bid_controller.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/features/navigation/controller/navigation_controller.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';
import 'package:junk_removal_provider/utils/constants/app_utils.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../data/notification/controller/notification_controller.dart';
import '../../../../data/models/user_model.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/model/provider_model.dart';
import '../../../dashboard/controller/dashboard_controller.dart';
import '../../../navigation/view/navigation_menu.dart';

class PlacedSkipBid extends StatefulWidget {
  final SkipModelClass skip;
  // final String? addedNotes;
  final String? bidedAmount;

  PlacedSkipBid(
      {super.key, required this.skip,   this.bidedAmount});     //this.addedNotes
  final homeScreenController = DashboardController.instance;

  @override
  State<PlacedSkipBid> createState() => _PlacedSkipBidState();
} //

class _PlacedSkipBidState extends State<PlacedSkipBid> {
  final PlacedBidController controller = Get.put(PlacedBidController());

  final NotificationController notificationController =
      Get.put(NotificationController());

  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  // TextEditingController notesController = TextEditingController();
  var isLoading = false.obs;

  @override
  void initState() {
    // notesController.text = widget.addedNotes ?? "";
    controller.bidAmountController.text = widget.bidedAmount ?? "";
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

      if (dashboardController.providerModel.value == null) {
        MySnackBar.showError(
          title: "Error",
          message: "Provider data not found!",
        );

        return;
      }

      String bidAmount = controller.bidAmountController.text.trim();
      // String notes = notesController.text.trim();

      if (bidAmount.isEmpty) {
        MySnackBar.showWarning(
          title: "Error",
          message: "Bid amount cannot be empty!",
        );
        return;
      }

      String skipRequestId = widget.skip.skipRequestId.toString();
      DocumentReference junkRequestRef = FirebaseFirestore.instance
          .collection("skipRequests")
          .doc(skipRequestId);

      DocumentSnapshot snapshot = await junkRequestRef.get();

      String oppositeUserId = snapshot.get('userId');
      print('oppositeUserId ----------- $oppositeUserId');
      await currentUserController.fetchUserById(oppositeUserId);

      final oppData = currentUserController.userModel.value;

      if (oppData?.fcmTokens != null && oppData!.fcmTokens!.isNotEmpty) {
        for (var token in oppData.fcmTokens ?? []) {
          await notificationController.sendPushNotification(
            token: token,
            title: 'New Bid Placed on ',
            body: 'You have a new bid on your junk request from a company.',
            senderId: currentUserController.providerModel.value?.authInfo?.userId,
            receiverId: [oppositeUserId],
            sentBy: 'provider',
          );
        }
      } else {
        print("-------- Notification condition not met");
      }

      // Provider Info

      var providerModel = dashboardController.providerModel.value;

      String providerId = providerModel?.authInfo?.userId ?? "";
      String companyName = providerModel?.businessInfo?.companyName ?? "";
      String companyLogo = providerModel?.businessInfo?.companyLogo ?? "";
      double ratings = _calculateAverageRating(providerModel?.reviews ?? []);
      double totalRatings = providerModel?.reviews?.length.toDouble() ?? 0.0;

      final String formatedTimeStamp = AppUtils.formattedCreatedAt();

      Map<String, dynamic> newBid = {
        "bidAmount": bidAmount,
        "bidStatus": "Pending",
        "companyName": companyName,
        "companyLogo": companyLogo,
        "providerId": providerId,
        // "notes": notes,
        "skipRequestId":  skipRequestId, // Add junk request ID for provider tracking
        "timestamp": formatedTimeStamp,
        "ratings": ratings,
        "compliments": totalRatings,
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
        List<dynamic> appliedSkipBids = [];

        if (providerSnapshot.exists) {
          var providerData =
              providerSnapshot.data() as Map<String, dynamic>? ?? {};
          if (providerData.containsKey('appliedSkipBids')) {
            appliedSkipBids = List.from(providerData['appliedSkipBids']);
          }
        }

        // Check if bid already exists in provider's document
        int existingProviderBidIndex = appliedSkipBids.indexWhere(
          (bid) => bid['skipRequestId'] == skipRequestId,
        );

        if (existingProviderBidIndex != -1) {
          appliedSkipBids[existingProviderBidIndex] =
              newBid; // Update bid in provider collection
        } else {
          appliedSkipBids.add(newBid);
        }

        // Update provider's document with applied bids
        await providerRef
            .set({"appliedSkipBids": appliedSkipBids}, SetOptions(merge: true));

        MySnackBar.showSuccess(
          title: "Success",
          message: existingBidIndex != -1
              ? "Your bid has been updated successfully."
              : "Your bid has been placed successfully.",
        );
        Get.back();
      } else {
        MySnackBar.showError(
          title: "Error",
          message: "The junk request does not exist.",
        );
        return;
      }

      MySnackBar.showSuccess(
          title: 'Success', message: 'Bid placed successfully.');

      Get.delete<NavigationMenuController>();
      Get.to(() => NavigationMenu(selectedIndex: 1));
    } catch (e) {
      MySnackBar.showError(
        title: "Error",
        message: "Failed to place the bid. Please try again.",
      );
      print("Error placing bid: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final skip = widget.skip; // Get the passed bid data
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(children: [
      Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: 'Place Your Quote',
          showBackButton: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),

              Stack(children: [
                Container(
                    height: height * 0.25,
                    width: width * 0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColor.mainColor.withOpacity(0.1)),
                    child: Image.asset(AppImages.skipHireIcon)),
                Positioned(
                  bottom: height * 0.02,
                  right: width * 0.03,
                  child: MyTextPoppins(
                    text: "${skip.skipSize}",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                )
              ]),
              SizedBox(height: height * 0.02),

              _buildSectionTitle("Type :"),
              _buildContentText(skip.junkType?.capitalize ?? '', width * 0.9),

              SizedBox(height: height * 0.015),

              _buildSectionTitle("Special Instructions :"),
              _buildContentText(
                  skip.instruction?.capitalizeFirst ?? '', width * 0.9),
              SizedBox(height: height * 0.015),
              _buildDateTimeField("Service Date :", skip.serviceDate ?? ""),

              SizedBox(height: height * 0.015),

              _buildSectionTitle("Location :"),
              _buildLocationField(skip.address?.capitalize ?? ''),

              SizedBox(height: 12),
              // _buildInputField(
              //     widget.addedNotes != null ? "Added Notes" : "Add Notes",
              //     "Add notes here...",
              //     notesController,
              //     widget.addedNotes != null),

              SizedBox(height: height * 0.015),

              // Bid Amount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // _buildText("Your share :", "€96.65"),
                      // _buildText("D-Clutter share :", "€25.57"),
                      // _buildText("Credit card fees :", "€2.78"),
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
                      keyboardType: TextInputType.number,
                      // readOnly: widget.addedNotes != null,
                      decoration: InputDecoration(
                        hintText: "Enter your Bid",
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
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
              widget.bidedAmount == null
                  ? Row(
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
                            await placeBid(context); // Place the bid
                            isLoading.value = false;
                          },
                          icon: SvgPicture.asset('assets/icons/place_bid.svg'),
                          label: Text(
                            'Place Quote',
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
                    )
                  : SizedBox(),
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: MyTextPoppins(
        text: title,
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Colors.black,
      ),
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

  Widget _buildInputField(String label, String hintText,
      TextEditingController controller, bool readOnly) {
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
            readOnly: readOnly,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: hintText,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizer.inputFieldRadius),
                borderSide: BorderSide(color: AppColor.containerGreyBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColor.mainColor),
              ),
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
            "\$${value.toStringAsFixed(2)}",
            style: TextStyle(
                fontSize: 14,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }
}
