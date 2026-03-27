import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';  
import '../../../controllers/current_user_controller.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/constants/app_utils.dart';
import '../../auth/model/provider_model.dart';

class BidScreenController extends GetxController {
  final CurrentUserController currentUserController = Get.find();
  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;
  // Initialize to true so featured job card shows loading initially
  var isJunkRemovalLoading = true.obs;
  var isSkipLoading = true.obs;
  
  // Loading states for applied bids
  var isAppliedJunkRemovalLoading = false.obs;
  var isAppliedSkipLoading = false.obs;

  // Reactive lists to store filtered bids
  RxList<BidModelClass> junkRemovalBids = <BidModelClass>[].obs;
  RxList<SkipModelClass> skipRequests = <SkipModelClass>[].obs;
  
  // Reactive lists to store applied bids
  RxList<BidModelClass> appliedJunkRemovalBids = <BidModelClass>[].obs;
  RxList<SkipModelClass> appliedSkipRequests = <SkipModelClass>[].obs;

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

      filteredBids.sort((a, b) => AppUtils.parseTimestamp(b.timestamp).compareTo(AppUtils.parseTimestamp(a.timestamp)));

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

      filteredBids.sort((a, b) => AppUtils.parseTimestamp(b.timestamp).compareTo(AppUtils.parseTimestamp(a.timestamp)));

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

  /// Fetch applied junk removal bids (bids where provider has placed a bid)
  Future<void> fetchAppliedJunkRemovalBids(String providerId) async {
    try {
      isAppliedJunkRemovalLoading.value = true;

      var snapshot = await FirebaseFirestore.instance
          .collection('junk_requests')
          .get();

      var bids = snapshot.docs.map((doc) {
        return BidModelClass.fromJson(doc.data(), doc.id);
      }).toList();

      // Filter bids where provider has placed a bid
      var appliedBids = bids.where((bid) {
        bool hasPlacedBid = bid.placedBids.isNotEmpty &&
            bid.placedBids.any((b) => b['providerId'] == providerId);

        bool isPending = bid.status == "pending";
        bool isAccepted = bid.status == "accepted";

        // Handle accepted bids - don't show if this provider's bid was accepted
        bool isBidAccepted = false;
        if (bid.acceptedBid != null && bid.acceptedBid!.isNotEmpty) {
          String? acceptedProviderId = bid.acceptedBid?['providerId'];
          if (acceptedProviderId == providerId) {
            isBidAccepted = true; // Don't show this bid (it's been accepted)
          }
        }

        return hasPlacedBid && (isPending || (isAccepted && !isBidAccepted));
      }).toList();

      appliedBids.sort((a, b) => AppUtils.parseTimestamp(b.timestamp).compareTo(AppUtils.parseTimestamp(a.timestamp)));

      appliedJunkRemovalBids.value = appliedBids;
    } catch (e) {
      print('Error fetching applied junk removal bids: $e');
      appliedJunkRemovalBids.value = [];
    } finally {
      isAppliedJunkRemovalLoading.value = false;
    }
  }

  /// Fetch applied skip requests (bids where provider has placed a bid)
  Future<void> fetchAppliedSkipRequests(String providerId) async {
    try {
      isAppliedSkipLoading.value = true;

      var snapshot = await FirebaseFirestore.instance
          .collection('skipRequests')
          .get();

      var skipBids = snapshot.docs.map((doc) {
        return SkipModelClass.fromJson(doc.data(), doc.id);
      }).toList();

      // Filter bids where provider has placed a bid
      var appliedBids = skipBids.where((bid) {
        bool hasPlacedBid = bid.placedBids.isNotEmpty &&
            bid.placedBids.any((b) => b['providerId'] == providerId);

        bool isPending = bid.status == "pending";
        bool isAccepted = bid.status == "accepted";

        // Handle accepted bids - don't show if this provider's bid was accepted
        bool isBidAccepted = false;
        if (bid.acceptedBid != null && bid.acceptedBid!.providerId != null) {
          String? acceptedProviderId = bid.acceptedBid!.providerId;
          if (acceptedProviderId == providerId) {
            isBidAccepted = true; // Don't show this bid (it's been accepted)
          }
        }

        return hasPlacedBid && (isPending || (isAccepted && !isBidAccepted));
      }).toList();

      appliedBids.sort((a, b) => AppUtils.parseTimestamp(b.timestamp).compareTo(AppUtils.parseTimestamp(a.timestamp)));

      appliedSkipRequests.value = appliedBids;
    } catch (e) {
      print('Error fetching applied skip requests: $e');
      appliedSkipRequests.value = [];
    } finally {
      isAppliedSkipLoading.value = false;
    }
  }

  /// Fetch both applied junk removal and skip requests
  Future<void> fetchAllAppliedBids(String providerId) async {
    await Future.wait([
      fetchAppliedJunkRemovalBids(providerId),
      fetchAppliedSkipRequests(providerId),
    ]);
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

    remaining.sort((a, b) {
      String? timestampA = a.isSkip ? a.skipBid?.timestamp : a.junkBid?.timestamp;
      String? timestampB = b.isSkip ? b.skipBid?.timestamp : b.junkBid?.timestamp;
      return AppUtils.parseTimestamp(timestampB).compareTo(AppUtils.parseTimestamp(timestampA));
    });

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
