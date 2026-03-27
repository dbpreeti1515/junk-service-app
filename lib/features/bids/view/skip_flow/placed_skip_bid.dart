import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/bids/controller/placed_bid_controller.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_cache_image.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../data/notification/controller/notification_controller.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_utils.dart';
import '../../../dashboard/controller/dashboard_controller.dart';

class PlacedSkipBid extends StatefulWidget {
  final SkipModelClass skip;
  // final String? addedNotes;
  final String? bidedAmount;
  final String origin;
  PlacedSkipBid(
      {super.key,
      required this.skip,
      this.bidedAmount,
      required this.origin}); //this.addedNotes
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
    super.initState();
    // notesController.text = widget.addedNotes ?? "";
    controller.bidAmountController.text = widget.bidedAmount ?? "";
  }

  @override
  Widget build(BuildContext context) {
    final skip = widget.skip; // Get the passed bid data
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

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

                  Stack(children: [
                    Container(
                        height: height * 0.25,
                        width: width * 0.9,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColor.mainColor.withOpacity(0.1)),
                        child: ClipRRect(
                          child: ChatCacheImage(
                            image: skip.image ?? '',
                            isNetworkImage: true,
                            fit: BoxFit.contain,
                            width: double.infinity,
                            height: double.infinity,
                            borderRadius: BorderRadius.circular(12),
                            errorWidget: Icon(Icons.error),
                          ),
                        )),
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
                  _buildContentText(
                      skip.junkType?.capitalize ?? '', width * 0.9),

                  SizedBox(height: height * 0.015),

                  _buildSectionTitle("Special Instructions :"),
                  _buildContentText(
                      skip.instruction?.capitalizeFirst ?? '', width * 0.9),
                  SizedBox(height: height * 0.015),
                  _buildDateTimeField("Service Date :", AppUtils.formatBidDate(skip.serviceDate ?? "")),

                  SizedBox(height: height * 0.015),

                  _buildSectionTitle("Location :"),
                  _buildLocationField(skip.address?.capitalize ?? ''),

                  SizedBox(height: height * 0.015),

                  _buildSectionTitle("Eircode :"),
                  _buildLocationField(skip.eircode ?? ''),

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
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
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
                                isLoading.value = true;
                                await controller.placeSkipBid(
                                    context,
                                    widget.skip.skipRequestId.toString(),
                                    widget.origin);
                                isLoading.value = false;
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
