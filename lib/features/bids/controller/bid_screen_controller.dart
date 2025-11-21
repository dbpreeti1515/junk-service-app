import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';  
import '../../../controllers/current_user_controller.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../auth/model/provider_model.dart';

class BidScreenController extends GetxController {
  final CurrentUserController currentUserController = Get.find();
  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;
  var isJunkRemovalLoading = false.obs;
  var isSkipLoading = false.obs;

  // Reactive lists to store filtered bids
  RxList<BidModelClass> junkRemovalBids = <BidModelClass>[].obs;
  RxList<SkipModelClass> skipRequests = <SkipModelClass>[].obs;

  // var notesVisibilityMap = <int, bool>{}.obs;
  RxMap<int, bool> notesVisibilityMap = <int, bool>{}.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  /// Fetch junk removal bids (normal fetch, not stream)
  Future<void> fetchJunkRemovalBids(String providerId) async {
    var provider = currentUserController.providerModel.value;
    ServiceDetails? serviceDetails = provider?.serviceDetails;

    if (serviceDetails == null) {
      junkRemovalBids.value = [];
      return;
    }

    try {
      isJunkRemovalLoading.value = true;

      bool isNationwide = serviceDetails.nationwide ?? false;
      List<RoutingKey> routingKeys = serviceDetails.routingKey ?? [];

      var snapshot = await FirebaseFirestore.instance
          .collection('junk_requests')
          .get();

      var bids = snapshot.docs.map((doc) {
        return BidModelClass.fromJson(doc.data(), doc.id);
      }).toList();

      // ✅ Filtering logic (same as before)
      var filteredBids = bids.where((bid) {
        if (isNationwide) return true;
        String? userEircode = bid.eircode;

        if (userEircode == null || userEircode.length < 3) return false;
        String userEircodePrefix = userEircode.substring(0, 3).toUpperCase();
        bool matchesRoutingKey = routingKeys.any((routingKey) {
          return routingKey.keys
                  ?.any((key) => key.toUpperCase() == userEircodePrefix) ??
              false;
        });

        bool alreadyBid = bid.placedBids.any((b) => b['providerId'] == providerId);
        bool bidAccepted = bid.acceptedBid != null &&
            bid.acceptedBid!['providerId'] != null &&
            bid.acceptedBid!['providerId'] != providerId;
        bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted";
        bool bidCompleted = bid.status?.toLowerCase() == "completed";

        // print('Already Bid: $alreadyBid');

        // print( 'Checking Radius: $isWithinRadius ----- Providers Location -- ${provider?.businessInfo?.companyAddress} ----- Provider Service Radius --: ${provider?.businessInfo?.radius} ----- User Location ---: ${bid.location} ----- User Eircode--: ${bid.eircode} && Provider Eircode--: ${provider?.businessInfo?.eirCode} ---- Bid Status--: ${bid.status} ----- Bid Id-- ${bid.junkRequestId}');

        // print('Available Bid ${bid.junkRequestId}');

        // print('Placed Bid: ${bid.placedBids[0]['providerId']}');

        // print('Bid Accepted: $bidAccepted');

        // print("------bidStatusAccepted ${bidStatusAccepted}");

        // print(" Bid ID: ${bid.junkRequestId}, Status: ${bid.status}");

        // print('--------------Fetched Bid ID: ${bid.junkRequestId}');

        return matchesRoutingKey &&
            !alreadyBid &&
            !bidAccepted &&
            !bidStatusAccepted &&
            !bidCompleted;
      }).toList();

      junkRemovalBids.value = filteredBids;
    } catch (e) {
      print('Error fetching junk removal bids: $e');
      junkRemovalBids.value = [];
    } finally {
      isJunkRemovalLoading.value = false;
    }
  }

  /// Fetch skip requests (normal fetch, not stream)
  Future<void> fetchSkipRequests(String providerId) async {
    var provider = currentUserController.providerModel.value;
    ServiceDetails? serviceDetails = provider?.serviceDetails;

    if (serviceDetails == null) {
      skipRequests.value = [];
      return;
    }

    try {
      isSkipLoading.value = true;

      bool isNationwide = serviceDetails.nationwide ?? false;
      List<RoutingKey> routingKeys = serviceDetails.routingKey ?? [];

      var snapshot = await FirebaseFirestore.instance
          .collection('skipRequests')
          .get();

      var skipBids = snapshot.docs.map((doc) {
        return SkipModelClass.fromJson(doc.data(), doc.id);
      }).toList();

      var filteredBids = skipBids.where((bid) {
        if (isNationwide) {
          // Provider covers all areas
          return !_alreadyBidOrAccepted(bid, providerId);
        }

        String? userEircode = bid.eircode;
        if (userEircode == null || userEircode.length < 3) return false;
        String userEircodePrefix = userEircode.substring(0, 3).toUpperCase();

        bool matchesRoutingKey = routingKeys.any((routingKey) {
          return routingKey.keys
                  ?.any((key) => key.toUpperCase() == userEircodePrefix) ??
              false;
        });

        bool alreadyBid =
            bid.placedBids.any((b) => b['providerId'] == providerId);
        bool bidAccepted = bid.acceptedBid != null &&
            bid.acceptedBid!.providerId != null && 
            bid.acceptedBid!.providerId != providerId;
        print('Bid Accepted: $bidAccepted');

        bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted";
        print("------bidStatusAccepted $bidStatusAccepted");

        print("END Bid ID: ${bid.junkRequestId}, Status: ${bid.status}");

        return matchesRoutingKey &&
            !alreadyBid &&
            !bidAccepted &&
            !bidStatusAccepted;
      }).toList();

      skipRequests.value = filteredBids;
    } catch (e) {
      print('Error fetching skip requests: $e');
      skipRequests.value = [];
    } finally {
      isSkipLoading.value = false;
    }
  }

  /// Fetch both junk removal and skip requests
  Future<void> fetchAllBids(String providerId) async {
    await Future.wait([
      fetchJunkRemovalBids(providerId),
      fetchSkipRequests(providerId),
    ]);
  }

  /// Refresh bids data
  Future<void> refreshBids(String providerId) async {
    await fetchAllBids(providerId);
  }

  DashboardBidSelection getDashboardBidSelection(String? serviceType) {
    final normalizedService = serviceType?.toLowerCase();
    final junkList = List<BidModelClass>.from(junkRemovalBids);
    final skipList = List<SkipModelClass>.from(skipRequests);

    DashboardBidItem? takeJunk() {
      if (junkList.isEmpty) return null;
      return DashboardBidItem.junk(junkList.removeAt(0));
    }

    DashboardBidItem? takeSkip() {
      if (skipList.isEmpty) return null;
      return DashboardBidItem.skip(skipList.removeAt(0));
    }

    DashboardBidItem? featured;

    if (normalizedService == 'junk removal') {
      featured = takeJunk() ?? takeSkip();
    } else if (normalizedService == 'skip hire') {
      featured = takeSkip() ?? takeJunk();
    } else if (normalizedService == 'both') {
      if (junkList.isNotEmpty && skipList.isNotEmpty) {
        if (junkList.length >= skipList.length) {
          featured = takeJunk();
        } else {
          featured = takeSkip();
        }
      } else if (junkList.isNotEmpty) {
        featured = takeJunk();
      } else {
        featured = takeSkip();
      }
    } else {
      featured = takeJunk() ?? takeSkip();
    }

    final remaining = <DashboardBidItem>[];
    remaining.addAll(junkList.map(DashboardBidItem.junk));
    remaining.addAll(skipList.map(DashboardBidItem.skip));

    bool isLoading;
    if (normalizedService == 'skip hire') {
      isLoading = isSkipLoading.value;
    } else if (normalizedService == 'both') {
      isLoading = isJunkRemovalLoading.value || isSkipLoading.value;
    } else {
      isLoading = isJunkRemovalLoading.value;
    }

    return DashboardBidSelection(
      featured: featured,
      remaining: remaining,
      isLoading: isLoading,
    );
  }

  bool _alreadyBidOrAccepted(SkipModelClass bid, String providerId) {
    bool alreadyBid =
        bid.placedBids.any((b) => b['providerId'] == providerId);
    bool bidAccepted = bid.acceptedBid != null &&
        bid.acceptedBid!.providerId != null &&
        bid.acceptedBid!.providerId != providerId;
    bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted";
    return alreadyBid || bidAccepted || bidStatusAccepted;
  }

  Future<void> updateSkipStatus(String jobId, String userId) async {
    final providerId = FirebaseAuth.instance.currentUser?.uid;

    if (providerId == null || userId.isEmpty) {
      print('Error: providerId or userId is null/empty');
      return;
    }

    try {
      print('~~~~~~ In update');
      isLoading.value = true;
      await FirebaseFirestore.instance
          .collection('providers')
          .doc(providerId)
          .collection('skipRequests')
          .doc(jobId)
          .update({
        'status': 'accepted',
      });

      print('Job status updated successfully in provider collection');
      final userDocRef =
          FirebaseFirestore.instance.collection('users').doc(userId);
      final userDoc = await userDocRef.get();
      if (!userDoc.exists) {
        print('Error: User document does not exist');
        return;
      }
//
      List<dynamic> skipRequests = userDoc.data()?['skip_requests'] ?? [];

      print('Fetched skip_requests: $skipRequests');

      int index = skipRequests
          .indexWhere((element) => element['skipRequestId'] == jobId);

      if (index != -1) {
        skipRequests[index]['status'] = 'accepted';

        print('Modified skip_requests: $skipRequests');

        await userDocRef.update({'skip_requests': skipRequests});

        print('Job status updated successfully in user collection');
      } else {
        print('Error: Job not found in user skip_requests');
      }

      Get.back();
      MySnackBar.showSuccess(
          title: 'Success', message: 'Skip Job accepted successfully');
      print('Job status updated successfully in user collection');
    } catch (e) {
      print('Error updating job status: $e');
    } finally {
      isLoading.value = false;
    }
  }

}

class DashboardBidItem {
  final bool isSkip;
  final BidModelClass? junkBid;
  final SkipModelClass? skipBid;

  const DashboardBidItem._({
    required this.isSkip,
    this.junkBid,
    this.skipBid,
  });

  factory DashboardBidItem.junk(BidModelClass bid) =>
      DashboardBidItem._(isSkip: false, junkBid: bid);

  factory DashboardBidItem.skip(SkipModelClass bid) =>
      DashboardBidItem._(isSkip: true, skipBid: bid);
}

class DashboardBidSelection {
  final DashboardBidItem? featured;
  final List<DashboardBidItem> remaining;
  final bool isLoading;

  DashboardBidSelection({
    required this.featured,
    required this.remaining,
    required this.isLoading,
  });
}
