import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/bids/controller/placed_bid_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_utils.dart';
import '../../../auth/model/provider_model.dart';
import '../../../dashboard/controller/dashboard_controller.dart';

class PlaceBidScreen extends StatefulWidget {
  final BidModelClass bid;
  // final String? addedNotes;
  final String? bidedAmount;
  final String origin;

  // ✅ Use named parameters
  PlaceBidScreen(
      {super.key,
      required this.bid,
      this.bidedAmount,
      required this.origin}); //this.addedNotes
//
  final homeScreenController = DashboardController.instance;

  @override
  State<PlaceBidScreen> createState() => _PlaceBidScreenState();
}

class _PlaceBidScreenState extends State<PlaceBidScreen> {
  final PlacedBidController controller = Get.put(PlacedBidController());
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // notesController.text = widget.addedNotes ?? "";
    // controller.bidAmountController.text = widget.bidedAmount ?? "";
    controller.setInitialBidAmount(widget.bidedAmount ?? "");
    super.initState();
  }

  // void showBidPlacedBottomSheet(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     isDismissible: false,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     builder: (_) => const BidPlacedBottomSheet(),
  //   );
  //
  //   Future.delayed(const Duration(seconds: 3), () {
  //     if (Get.isBottomSheetOpen ?? false) {
  //       Get.back(); // Close the bottom sheet
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final bid = widget.bid; // Get the passed bid data
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    print('Clicked bid is ---- ${bid.junkRequestId}');
    return Stack(children: [
      GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          top: false,
          child: Scaffold(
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
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Center(
                                          child: Icon(Icons.error,
                                              color: Colors.red),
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
                      count: widget.bid.images!.length,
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
                  _buildContentText(
                      bid.junkType?.capitalize ?? '', width * 0.9),

                  SizedBox(height: 12),
                  _buildSectionTitle(
                    "Expected amount of junk to be disposed",
                  ),

                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoColumn(
                          "Volume :", bid.volume ?? '', "cubic yards"),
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
                  _buildDateTimeField("Service Date :", AppUtils.formatBidDate(bid.serviceDate ?? "")),

                  SizedBox(height: 12),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle(
                        "Service Time :",
                      ),
                      bid.isFlexible == true
                          ? _buildContentText("Flexible", width * 0.9)
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment
                                  .center, // Align items vertically at center
                              children: [
                                Expanded(
                                  child: _buildContentText(
                                      "${bid.serviceStartTime}", width * 0.02),
                                ),
                                SizedBox(width: width * 0.02),
                                Expanded(
                                  child: _buildContentText(
                                      "${bid.startPeriod}", width * 0.01),
                                ),
                                SizedBox(width: width * 0.02),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: MyTextPoppins(
                                      text: 'To',
                                      fontSize: AppSizer.fontSize14),
                                ),
                                Expanded(
                                  child: _buildContentText(
                                      "${bid.serviceEndTime}", width * 0.02),
                                ),
                                SizedBox(width: width * 0.02),
                                Expanded(
                                  child: _buildContentText(
                                      "${bid.endPeriod}", width * 0.01),
                                ),
                              ],
                            ),
                    ],
                  ),
                  SizedBox(height: 12),
                  _buildSectionTitle("Location :"),
                  _buildLocationField(bid.location?.capitalize ?? ''),

                  SizedBox(height: 12),
                  _buildSectionTitle("Eircode :"),
                  _buildLocationField(bid.eircode ?? ''),

                  // SizedBox(height: 12),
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
                          Obx(() => buildInfoTile(
                              "Company Share", controller.companyShare.value)),
                          Obx(() => buildInfoTile("Credit Card Fee",
                              controller.creditCardFee.value)),
                          Obx(() => buildInfoTile(
                              "Your Share", controller.yourShare.value,
                              isBold: true)),
                        ],
                      ),
                      widget.bidedAmount == null
                          ? SizedBox(
                              width: width * 0.4,
                              child: TextField(
                                controller: controller.bidAmountController,
                                // readOnly: widget.addedNotes != null,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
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
                            )
                          : Container(
                              width: width * 0.4,
                              height: height * 0.05,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: MyTextPoppins(
                                  text: "€ ${widget.bidedAmount}",
                                  fontSize: 14,
                                  color: Colors.black,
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
                                await controller.placeBid(
                                    context,
                                    bid.junkRequestId ?? '',
                                    bid.junkType ?? 'your request',
                                    widget.origin);
                              },
                              icon: SvgPicture.asset(
                                  'assets/icons/place_bid.svg'),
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
        ),
      ),
      Obx(() => controller.isLoading.value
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
