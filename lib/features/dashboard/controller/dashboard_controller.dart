import 'package:cloud_firestore/cloud_firestore.dart';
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
    } catch (e) {
      print("Error fetching provider data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ✅ Fetch pending/rejected bids count
  Future<void> fetchPendingBids(String providerId) async {
    try {
      var snapshot = await FirebaseFirestore.instance.collection('junk_requests').get();

      if (snapshot.docs.isNotEmpty) {
        int count = 0;

        for (var doc in snapshot.docs) {
          var data = doc.data() as Map<String, dynamic>;

          bool hasPlacedBid = data['placedBids'] != null &&
              (data['placedBids'] as List).any((bid) => bid['providerId'] == providerId);

          bool isPending = data['status'] == "pending";
          bool isRejected = data['status'] == "accepted" &&
              data['acceptedBid'] != null &&
              data['acceptedBid']['providerId'] != providerId;

          if (hasPlacedBid && (isPending || isRejected)) {
            count++;
          }
        }

        pendingBidsCount.value = count;
      } else {
        pendingBidsCount.value = 0;
      }
    } catch (e) {
      print("Error fetching pending bids: $e");
    }
  }

  // ✅ Fetch jobs in progress count
  Future<void> fetchJobsInProgress(String providerId) async {
    try {
      var snapshot = await FirebaseFirestore.instance.collection('junk_requests').get();

      if (snapshot.docs.isNotEmpty) {
        int count = 0;

        for (var doc in snapshot.docs) {
          var data = doc.data() as Map<String, dynamic>;

          // ✅ Check if the provider's bid was accepted
          bool isJobInProgress = data['status'] == "accepted" &&
              data['acceptedBid'] != null &&
              data['acceptedBid']['providerId'] == providerId;

          if (isJobInProgress) {
            count++;
          }
        }

        jobsInProgressCount.value = count;
      } else {
        jobsInProgressCount.value = 0;
      }
    } catch (e) {
      print("Error fetching jobs in progress: $e");
    }
  }
}
