import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlacedBidController extends GetxController {
  final TextEditingController bidAmountController = TextEditingController();

  RxDouble companyShare = 0.0.obs;
  RxDouble creditCardFee = 0.0.obs;
  RxDouble yourShare = 0.0.obs;

  double companySharePercentage =
  0.0; // final double companySharePercentage = 15.0;  // Company share (15%)
  double creditCardFeePercentage =
  0.0; // final double creditCardFeePercentage = 3.0;  //Credit card fee (3%)

  @override
  void onInit() {
    super.onInit();
    fetchShareDetails();
    bidAmountController.addListener(() {
      calculateShares(bidAmountController.text);
    });
  }

  void fetchShareDetails() {
    FirebaseFirestore.instance
        .collection('admins')
        .doc('ditE4hF6hWUQuaoABvsN')
        .get()
        .then((doc) {
      if (doc.exists) {
        Map<String, dynamic> data = doc.data()!['sharesDetail'];
        companySharePercentage = data['companyShare'].toDouble();
        creditCardFeePercentage = data['creditCardFee'].toDouble();
      }
      print('Share Details: ${doc.data()?['sharesDetail']}');
    });
  }

  void calculateShares(String value) {
    double bidAmount = double.tryParse(value) ?? 0.0;
    companyShare.value = (bidAmount * companySharePercentage) / 100;
    creditCardFee.value = (bidAmount * creditCardFeePercentage) / 100;
    yourShare.value = bidAmount - (companyShare.value + creditCardFee.value);
  }

  void setInitialBidAmount(String bidAmount) {
    bidAmountController.text = bidAmount;
    calculateShares(bidAmount);
  }

  @override
  void onClose() {
    bidAmountController.dispose();
    super.onClose();
  }
}
