import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlacedBidController extends GetxController {
  final TextEditingController bidAmountController = TextEditingController();

  RxDouble companyShare = 0.0.obs;
  RxDouble creditCardFee = 0.0.obs;
  RxDouble yourShare = 0.0.obs;

  final double companySharePercentage = 15.0; // Company share (15%)
  final double creditCardFeePercentage = 3.0; // Credit card fee (3%)

  void calculateShares(String value) {
    double bidAmount = double.tryParse(value) ?? 0.0;

    companyShare.value = (bidAmount * companySharePercentage) / 100;
    creditCardFee.value = (bidAmount * creditCardFeePercentage) / 100;
    yourShare.value = bidAmount - (companyShare.value + creditCardFee.value);
  }

  @override
  void onInit() {
    super.onInit();
    bidAmountController.addListener(() {
      calculateShares(bidAmountController.text);
    });
  }

  @override
  void onClose() {
    bidAmountController.dispose();
    super.onClose();
  }

}
