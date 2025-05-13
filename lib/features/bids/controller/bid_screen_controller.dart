import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/utils/utils.dart';

import '../../../controllers/current_user_controller.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../auth/model/provider_model.dart';

class BidScreenController extends GetxController {
  final CurrentUserController currentUserController = Get.find();
  var showSkipDetails = true.obs;
  var isExpanded = false.obs;
  var isLoading = false.obs;

  // var notesVisibilityMap = <int, bool>{}.obs;
  RxMap<int, bool> notesVisibilityMap = <int, bool>{}.obs;

  void toggleDetails() {
    showSkipDetails.value = !showSkipDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  Stream<List<BidModelClass>> fetchJunkRemovalBids(String providerId) {
    var provider = currentUserController.providerModel.value;
    double providerLat = provider?.coordinates?.latitude ?? 0.0;
    double providerLon = provider?.coordinates?.longitude ?? 0.0;
    double radius = provider?.businessInfo?.radius ?? 0.0;

    // String? providerEircode = provider?.businessInfo?.eirCode;

    // if (providerEircode == null || providerEircode.length < 3) {
    //   return Stream.value([]); // Return empty stream if eircode is invalid
    // }

    if (providerLat == 0.0 || providerLon == 0.0 || radius == 0.0) {
      return Stream.value([]);
    }

    // String eircodePrefix = providerEircode.substring(0, 3); // Get first 3 characters

    return FirebaseFirestore.instance
        .collection('junk_requests')
        // .where('eircode', isGreaterThanOrEqualTo: eircodePrefix)
        // .where('eircode', isLessThan: eircodePrefix + '\uf8ff')
        .snapshots()
        .map((snapshot) {
      var bids = snapshot.docs.map((doc) {
        return BidModelClass.fromJson(
            doc.data() as Map<String, dynamic>, doc.id);
      }).toList();

      // ✅ Filtering logic
      return bids.where((bid) {
        double userLat = bid.latitude ?? 0.0;
        double userLon = bid.longitude ?? 0.0;

        // Calculate the distance between the provider and the user
        double distance = Utils()
            .calculateDistance(providerLat, providerLon, userLat, userLon);

        // Check if the user's location is within the provider's radius
        bool isWithinRadius = distance <= radius;

        // Filtering logic based on the radius and other conditions
        bool alreadyBid =
            bid.placedBids.any((b) => b['providerId'] == providerId) ?? false;
        bool bidAccepted = bid.acceptedBid != null &&
            bid.acceptedBid!['providerId'] != null &&
            bid.acceptedBid!['providerId'] != providerId;
        bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted";

        // print('Already Bid: $alreadyBid');

        // print( 'Checking Radius: $isWithinRadius ----- Providers Location -- ${provider?.businessInfo?.companyAddress} ----- Provider Service Radius --: ${provider?.businessInfo?.radius} ----- User Location ---: ${bid.location} ----- User Eircode--: ${bid.eircode} && Provider Eircode--: ${provider?.businessInfo?.eirCode} ---- Bid Status--: ${bid.status} ----- Bid Id-- ${bid.junkRequestId}');

        // print('Available Bid ${bid.junkRequestId}');

        // print('Placed Bid: ${bid.placedBids[0]['providerId']}');

        // print('Bid Accepted: $bidAccepted');

        // print("------bidStatusAccepted ${bidStatusAccepted}");

        // print(" Bid ID: ${bid.junkRequestId}, Status: ${bid.status}");

        /// Again Fetching Provider data
        // currentUserController.fetchProviderData();
        // print('!!!! Provider Fetched Again');

        return isWithinRadius &&
            !alreadyBid &&
            !bidAccepted &&
            !bidStatusAccepted;
      }).toList();
    });
  }

  /// Updating the function to match the eir-code prefix
  Stream<List<SkipModelClass>> fetchSkipRequests(String providerId) {
    var provider = currentUserController.providerModel.value;
    double providerLat = provider?.coordinates?.latitude ?? 0.0;
    double providerLon = provider?.coordinates?.longitude ?? 0.0;
    double radius = provider?.businessInfo?.radius ?? 0.0;

    if (providerLat == 0.0 || providerLon == 0.0 || radius == 0.0) {
      return Stream.value([]);
    }

    return FirebaseFirestore.instance
        .collection('skipRequests')
        .snapshots()
        .map((snapshot) {
      var skipBids = snapshot.docs.map((doc) {
        return SkipModelClass.fromJson(doc.data(), doc.id);
      }).toList();

      return skipBids.where((bid) {
        print('START Bid ID: ${bid.junkRequestId}');

        double userLat = bid.latitude ?? 0.0;
        double userLon = bid.longitude ?? 0.0;

        // Calculate the distance between the provider and the user
        double distance = Utils()
            .calculateDistance(providerLat, providerLon, userLat, userLon);

        // Check if the user's location is within the provider's radius
        bool isWithinRadius = distance <= radius;

        bool alreadyBid =
            bid.placedBids.any((b) => b['providerId'] == providerId) ?? false;
        print('Already Bid: $alreadyBid');

        bool bidAccepted = bid.acceptedBid != null &&
            bid.acceptedBid!['providerId'] != null &&
            bid.acceptedBid!['providerId'] != providerId;
        print('Bid Accepted: $bidAccepted');

        bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted";
        print("------bidStatusAccepted $bidStatusAccepted");

        print("END Bid ID: ${bid.junkRequestId}, Status: ${bid.status}");

        return isWithinRadius &&
            !alreadyBid &&
            !bidAccepted &&
            !bidStatusAccepted;
      }).toList();
    });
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

// Widget _buildJunkRemovalList(String providerId) {
//   return StreamBuilder<List<BidModelClass>>(
//     stream: controller.fetchJunkRemovalBids(providerId),
//     builder: (context, snapshot) {
//       if (snapshot.connectionState == ConnectionState.waiting) {
//         return ListView.builder(
//           itemCount: 2,
//           itemBuilder: (context, index) => Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: CustomShimmer(
//               height: AppSizer.height * 0.275,
//               width: AppSizer.width * 0.95,
//               borderRadius: 12,
//             ),
//           ),
//         );
//       }
//       if (!snapshot.hasData || snapshot.data!.isEmpty) {
//         return const Center(child: Text("No Junk Removal Requests Found"));
//       }
//
//       var filteredBids = snapshot.data!;
//
//       return ListView.builder(
//         padding: const EdgeInsets.all(14),
//         itemCount: filteredBids.length,
//         itemBuilder: (context, index) {
//           var bid = filteredBids[index];
//           return GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => PlaceBidScreen(bid: bid),
//                 ),
//               );
//             },
//             child: BidCard(
//               iconPath: 'assets/icons/furniture_icon.svg',
//               title: bid.junkType?.capitalize ?? 'Unknown Junk',
//               customerName: bid.userName?.capitalize ?? 'Unknown User',
//               location: bid.location?.capitalize ?? 'Unknown Location',
//               description: bid.description?.capitalize ?? 'No Description',
//               date: bid.serviceDate ?? 'Unknown Date',
//               primaryButtonText: 'Cancel',
//               secondaryButtonText: 'Place Quote',
//               secondaryButtonIconPath: 'assets/icons/place_bid.svg',
//               onSecondaryButtonPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => PlaceBidScreen(bid: bid),
//                   ),
//                 );
//               },
//             ),
//           );
//         },
//       );
//     },
//   );
