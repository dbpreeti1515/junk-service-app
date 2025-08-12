import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/model/provider_model.dart';

class MyCompletedJobController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxList<MyJobsModel> completedJobs = <MyJobsModel>[].obs;


  var selectedBid = Rxn<MyJobsModel>();
  var providerModel = Rxn<ProviderModel>();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  var showSkipDetails = true.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void setSelectedBid(MyJobsModel job) {
    selectedBid.value = job;
  }

  /// Fetches completed jobs that have been rated by the current user
  Future<void> fetchCompletedAndRatedJobs() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        errorMessage.value = 'User not authenticated';
        return;
      }

      final querySnapshot = await _firestore
          .collection('junk_requests')
          .where('acceptedBid.providerId', isEqualTo: userId)
          .where('status', isEqualTo: 'completed')
          .where('isRated', isEqualTo: true)
          .get();

      completedJobs.value = querySnapshot.docs
          .map((doc) => MyJobsModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      errorMessage.value = 'Failed to load completed jobs: $e';
      debugPrint('Error fetching completed jobs: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchCompletedAndRatedJobs();
  }
}