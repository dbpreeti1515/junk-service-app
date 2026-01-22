import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/bottom_sheets/custom_bottom_sheet.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_utils.dart';
import '../../../auth/view/widgets/auth_button.dart';
import '../../../bids/view/widgets/toggle_widget.dart';
import '../../controller/transaction_history_controller.dart';

class TransactionHistoryScreen extends StatelessWidget {
  TransactionHistoryScreen({super.key});

  final TransactionHistoryController controller =
      Get.put(TransactionHistoryController());
  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    var user = currentUserController.providerModel.value;
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Transaction History',
          showBackButton: true,
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            controller.fetchPaymentHistory();
            controller.fetchSkipPaymentHistory();
            currentUserController.providerModel.refresh();
          },
          child: Column(
            children: [
              // Custom Tab Bar Replacement
              Container(
                margin: const EdgeInsets.all(8),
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
              SizedBox(
                height: 8,
              ),
              Column(
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Total Earned: ',
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: AppColor.mainColor,
                          ),
                        ),
                        TextSpan(
                          text: '€ ${user?.totalEarn?.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Obx(() {
                return Expanded(
                  child: controller.showSkipDetails.value
                      ? _buildJunkRemovalList()
                      : _buildSkipHireList(),
                );
              }),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: AuthButton(
                  text: 'Download PDF',
                  onPressed: () async {
                    showModalBottomSheet(
                      context: context,
                      builder: (contextt) => CustomBottomSheet(
                        title: "Are you sure you want to download the PDF?",
                        showButton: true,
                        otherButtonText: "Cancel",
                        buttonText: "Accept",
                        onButtonPressed: () async {
                          Navigator.pop(contextt);
                          await controller.generatePDF('junk');
                        },
                        showCrossButton: true,
                        height: AppSizer.height * 0.25,
                        autoClose: false,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // Junk Removal List
  Widget _buildJunkRemovalList() {
    return controller.isLoading.value
        ? const Center(child: CircularProgressIndicator())
        : controller.junkPaymentHistory.isEmpty
            ? Center(
                child: MyTextPoppins(
                    text: 'Transaction history not found',
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600))
            : ListView.separated(
                itemCount: controller.junkPaymentHistory.length,
                itemBuilder: (context, index) {
                  var paymentInfo = controller.junkPaymentHistory[index];
                  var status =
                      paymentInfo.paymentStatus == true ? 'Paid' : 'Pending';
                  var statusColor = paymentInfo.paymentStatus == true
                      ? Colors.green
                      : Colors.red;
                  return ListTile(
                      title: MyTextPoppins(
                          text: paymentInfo.requestName ?? '',
                          fontSize: AppSizer.fontSize16,
                          fontWeight: FontWeight.w600),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyTextPoppins(
                              text: "Bid Amount: € ${paymentInfo.bidAmount}",
                              color: Colors.black,
                              fontSize: 12),
                          MyTextPoppins(
                              text: AppUtils.formatCustomTimestamp(
                                  paymentInfo.timestamp ?? ''),
                              color: Colors.grey,
                              fontSize: 12),
                        ],
                      ),
                      trailing: Column(
                        children: [
                          MyTextPoppins(
                            text: "€ ${paymentInfo.amountPaid}",
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                          SizedBox(height: AppSizer.height * 0.015),
                          RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: "Status: ",
                                style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey)),
                            TextSpan(
                                text: status,
                                style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: statusColor)),
                          ]))
                        ],
                      ));
                },
                separatorBuilder: (_, __) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(
                    color: AppColor.containerGreyBorder,
                    thickness: 0.5,
                  ),
                ),
              );
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    return controller.isLoading.value
        ? const Center(child: CircularProgressIndicator())
        : controller.skipPaymentHistory.isEmpty
            ? Center(
                child: MyTextPoppins(
                    text: 'Transaction history not found',
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600))
            : ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: controller.skipPaymentHistory.length,
                itemBuilder: (context, index) {
                  var status =
                      controller.skipPaymentHistory[index].paymentStatus == true
                          ? 'Paid'
                          : 'Pending';
                  var statusColor =
                      controller.skipPaymentHistory[index].paymentStatus == true
                          ? Colors.green
                          : Colors.red;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: ListTile(
                        title: MyTextPoppins(
                            text: controller
                                    .skipPaymentHistory[index].requestName ??
                                '',
                            fontSize: AppSizer.fontSize16,
                            fontWeight: FontWeight.w600),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyTextPoppins(
                                text:
                                    "Bid Amount: € ${controller.skipPaymentHistory[index].bidAmount}",
                                color: Colors.black,
                                fontSize: 12),
                            MyTextPoppins(
                                text: AppUtils.formatCustomTimestamp(controller
                                        .skipPaymentHistory[index].timestamp ??
                                    ''),
                                color: Colors.grey,
                                fontSize: 12),
                          ],
                        ),
                        trailing: Column(
                          children: [
                            MyTextPoppins(
                              text:
                                  "€ ${controller.skipPaymentHistory[index].amountPaid}",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                            SizedBox(height: AppSizer.height * 0.015),
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: "Status: ",
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey)),
                              TextSpan(
                                  text: status,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: statusColor)),
                            ]))
                          ],
                        )),
                  );
                },
              );
  }
}
