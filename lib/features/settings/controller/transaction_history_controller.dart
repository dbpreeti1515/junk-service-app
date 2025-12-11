import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../utils/constants/app_sizes.dart';
import '../../../utils/constants/app_utils.dart';
import '../../auth/model/payment_history_model.dart';

class TransactionHistoryController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final RxBool isLoading = false.obs;
  final RxList<PaymentHistoryModel> junkPaymentHistory =
      <PaymentHistoryModel>[].obs;
  final RxList<PaymentHistoryModel> skipPaymentHistory =
      <PaymentHistoryModel>[].obs;

  var showSkipDetails = true.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  @override
  void onInit() {
    super.onInit();
    fetchPaymentHistory();
    fetchSkipPaymentHistory();
  }

  /// Fetches payment history from the current user's payment_history subcollection
  Future<void> fetchPaymentHistory() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        print('No user is printged in');
        return;
      }

      isLoading.value = true;

      // Fetch payment history from the user's paymentHistory subcollection
      final querySnapshot = await _firestore
          .collection('providers')
          .doc(user.uid)
          .collection('payment_history')
          .where('paymentStatus', isNotEqualTo: 'true')
          .get();

      // Convert documents to PaymentHistoryModel, store only junk type
      final junkPayments = querySnapshot.docs.map((doc) {
        return PaymentHistoryModel.fromJson({
          ...doc.data(),
          'requestId': doc.id,
        });
      }).where((payment) {
        final paymentType = (payment.type ?? '').trim().toLowerCase();
        return paymentType == 'junk';
      }).toList();

      junkPaymentHistory.value = junkPayments;

      print('Fetched ${junkPaymentHistory.length} junk payment records');
      // log full history
      print('Full junk payment history: ${junkPaymentHistory.value.toString()}');
    } catch (e) {
      print('Error fetching payment history: $e');
      Get.snackbar(
        'Error',
        'Failed to load payment history',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetches payment history from the current user's payment_history subcollection
  Future<void> fetchSkipPaymentHistory() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        print('No user is printged in');
        return;
      }

      isLoading.value = true;

      // Fetch payment history from the user's paymentHistory subcollection
      final querySnapshot = await _firestore
          .collection('providers')
          .doc(user.uid)
          .collection('payment_history')
          .where('paymentStatus', isNotEqualTo: 'true')
          .get();

      // Convert documents to PaymentHistoryModel, store only skip type
      final skipPayments = querySnapshot.docs.map((doc) {
        return PaymentHistoryModel.fromJson({
          ...doc.data(),
          'requestId': doc.id,
        });
      }).where((payment) {
        final paymentType = (payment.type ?? '').trim().toLowerCase();
        return paymentType == 'skip';
      }).toList();

      skipPaymentHistory.value = skipPayments;

      print('Fetched ${skipPaymentHistory.length} skip payment records'); 
    } catch (e) {
      print('Error fetching payment history: $e');
      Get.snackbar(
        'Error',
        'Failed to load payment history',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Function to generate and save PDF
  Future<void> generatePDF(String type) async {
    try {
      AppRes.appContext.loaderOverlay.show();
      final pdf = pw.Document();
      final outputDirectory = await getExternalStorageDirectory();
      final filePath = "${outputDirectory!.path}/transaction-history.pdf";

      final ttf =
          pw.Font.ttf(await rootBundle.load('assets/fonts/roboto-regular.ttf'));

      // Generate the PDF content
      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Column(
              children: [
                pw.Text('Transaction History',
                    style: pw.TextStyle(
                        fontSize: 24, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 20),
                pw.TableHelper.fromTextArray(
                  headers: [
                    'Job Name',
                    'Amount Paid',
                    'Payment Status',
                    'Quote Amount',
                    'Date & Time',
                  ],
                  data: type == 'junk'
                      ? junkPaymentHistory.map((payment) {
                          return [
                            payment.requestName ?? '',
                            '€${payment.amountPaid}',
                            if (payment.paymentStatus == 'twentyPercentPaid')
                              'Twenty Percent Paid'
                            else
                              'Full Payment Paid',
                            '€${payment.bidAmount}',
                            AppUtils.formatCustomTimestamp(
                                payment.timestamp ?? '')
                          ];
                        }).toList()
                      : skipPaymentHistory.map((payment) {
                          return [
                            payment.requestName ?? '',
                            '€${payment.amountPaid}',
                            if (payment.paymentStatus == 'twentyPercentPaid')
                              'Twenty Percent Paid'
                            else
                              'Full Payment Paid',
                            '€${payment.bidAmount}',
                            AppUtils.formatCustomTimestamp(
                                payment.timestamp ?? '')
                          ];
                        }).toList(),
                  headerStyle:
                      pw.TextStyle(fontWeight: pw.FontWeight.bold, font: ttf),
                  cellStyle: pw.TextStyle(font: ttf),
                ),
              ],
            );
          },
        ),
      );

      // Save the PDF file to the device
      final outputFile = File(filePath);
      await outputFile.writeAsBytes(await pdf.save());

      // Open the generated PDF file
      await OpenFile.open(filePath);

      print("PDF saved at: $filePath");
      Fluttertoast.showToast(
        msg: "PDF file successfully saved at: $filePath",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } catch (e) {
      print('Error generating PDF: $e');
      Fluttertoast.showToast(
        msg: "Something Went Wrong! Failed to generate PDF",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } finally {
      AppRes.appContext.loaderOverlay.hide();
    }
  }
}
