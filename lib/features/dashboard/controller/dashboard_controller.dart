import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';
import '../../auth/model/provider_model.dart';

class DashboardController extends GetxController {
  final ProviderRepository providerRepository = ProviderRepository();
  static DashboardController get instance => Get.find();

  var providerModel = Rxn<ProviderModel>();
  RxBool isLoading = true.obs;
  RxString companyName = ''.obs;
  RxInt appliedBidsCount = 0.obs;
  RxInt pendingBidsCount = 0.obs;
  RxInt jobsInProgressCount = 0.obs;

  Future<void> fetchProvider(String uid) async {
    isLoading.value = true;

    try {
      var document = await FirebaseFirestore.instance.collection('providers').doc(uid).get();

      if (document.exists) {
        providerModel.value = ProviderModel.fromJson(document.data()!);
        companyName.value = providerModel.value!.businessInfo?.companyName ?? "Unknown Company";

        if (document.data()!.containsKey('appliedBids') && document.data()!['appliedBids'] is List) {
          appliedBidsCount.value = (document.data()!['appliedBids'] as List).length;
        } else {
          appliedBidsCount.value = 0;
        }

        // ✅ Fetch counts for pending bids & jobs in progress
        await fetchPendingBids(uid);
        await fetchJobsInProgress(uid);

        print("Provider Name: ${companyName.value}");
        // print("Provider companyLogo: ${companyLogo.value}");
        print("Applied Bids Count: ${appliedBidsCount.value}");
        print("Pending Bids Count: ${pendingBidsCount.value}");
        print("Jobs In Progress Count: ${jobsInProgressCount.value}");
      } else {
        print("No provider data found.");
      }
    } catch (e,s) {
      print("Error fetching provider data: $e -- stack trace: $s");
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ Fetches the count of pending bids for a given provider.
  Future<void> fetchPendingBids(String providerId) async {
    try {
      // Firestore instance
      final firestore = FirebaseFirestore.instance;
      final List<String> collections = ['junk_requests', 'skipRequests'];

      int count = 0;

      for (String collection in collections) {
        var snapshot = await firestore.collection(collection).get();

        if (snapshot.docs.isNotEmpty) {
          for (var doc in snapshot.docs) {
            var data = doc.data() as Map<String, dynamic>?;

            if (data != null) {
              bool hasPlacedBid = data['placedBids'] != null &&
                  (data['placedBids'] as List)
                      .any((bid) => bid['providerId'] == providerId);

              bool isPending = data['status'] == "pending";
              bool isRejected = data['status'] == "accepted" &&
                  data['acceptedBid'] != null &&
                  data['acceptedBid']['providerId'] != providerId;

              if (hasPlacedBid && (isPending || isRejected)) {
                count++;
              }
            }
          }
        }
      }

      pendingBidsCount.value = count;
    } catch (e) {
      // debugPrint("❌ Error fetching pending bids: $e");
    }
  }


  /// ✅ Fetches the count of jobs in progress for a given provider...
  Future<void> fetchJobsInProgress(String providerId) async {
    try {
      // References to Firestore collections
      final firestore = FirebaseFirestore.instance;
      final List<String> collections = ['junk_requests', 'skipRequests'];

      int count = 0;

      for (String collection in collections) {
        var snapshot = await firestore.collection(collection).get();

        if (snapshot.docs.isNotEmpty) {
          for (var doc in snapshot.docs) {
            var data = doc.data() as Map<String, dynamic>?;

            if (data != null &&
                data['status'] == "accepted" &&
                data['acceptedBid'] != null &&
                data['acceptedBid']['providerId'] == providerId) {
              count++;
            }
          }
        }
      }

      jobsInProgressCount.value = count;
    } catch (e) {
      // debugPrint("❌ Error fetching jobs in progress: $e");
    }
  }


// ✅ Fetch jobs in progress count
  // Future<void> fetchJobsInProgress(String providerId) async {
  //   try {
  //     var snapshot = await FirebaseFirestore.instance.collection('junk_requests').get();
  //     var snapshot2 = await FirebaseFirestore.instance.collection('skipRequests').get();
  //     int count = 0;
  //     if (snapshot.docs.isNotEmpty) {
  //
  //       for (var doc in snapshot.docs) {
  //         var data = doc.data() as Map<String, dynamic>;
  //
  //         // ✅ Check if the provider's bid was accepted
  //         bool isJobInProgress = data['status'] == "accepted" &&
  //             data['acceptedBid'] != null &&
  //             data['acceptedBid']['providerId'] == providerId;
  //
  //         if (isJobInProgress) {
  //           count++;
  //         }
  //       }
  //
  //       jobsInProgressCount.value = count;
  //     } else {
  //       jobsInProgressCount.value = 0;
  //     }
  //
  //     if (snapshot2.docs.isNotEmpty) {
  //       for (var doc in snapshot2.docs) {
  //         var data = doc.data() as Map<String, dynamic>;
  //
  //         // ✅ Check if the provider's bid was accepted
  //         bool isJobInProgress = data['status'] == "accepted" &&
  //             data['acceptedBid'] != null &&
  //             data['acceptedBid']['providerId'] == providerId;
  //
  //         if (isJobInProgress) {
  //           count++;
  //         }
  //       }
  //
  //
  //     } else {
  //       jobsInProgressCount.value = 0;
  //     }
  //
  //     jobsInProgressCount.value = count;
  //
  //   } catch (e) {
  //     print("Error fetching jobs in progress: $e");
  //   }
  // }
}
