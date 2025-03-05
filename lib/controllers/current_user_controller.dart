import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/model/provider_model.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';

class CurrentUserController extends GetxController {
  final ProviderRepository repository = ProviderRepository();

  Rx<ProviderModel?> providerModel = Rx<ProviderModel?>(null);
  var isLoading = false.obs;

  Future<void> fetchProviderData() async {
    String providerId = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (providerId.isEmpty) return;

    // Fetch provider document
    DocumentSnapshot providerDoc = await FirebaseFirestore.instance
        .collection('providers')
        .doc(providerId)
        .get();

    // Fetch skipRequests subcollection
    // List<SkipRequests> skipRequests = await fetchSkipRequests(providerId);

    // Convert document to ProviderModel
    // providerModel.value = ProviderModel.fromJson({
    //   ...?providerDoc.data() as Map<String, dynamic>?,
    //   'skipRequests': skipRequests.map((e) => e.toJson()).toList(),
    // });
  }

  // Future<List<SkipRequests>> fetchSkipRequests(String providerId) async {
  //   QuerySnapshot subCollectionSnap = await FirebaseFirestore.instance
  //       .collection('providers')
  //       .doc(providerId)
  //       .collection('skipRequests')
  //       .get();
  //
  //   print('Sub-collection fetched');
  //
  //   return subCollectionSnap.docs
  //       .map((doc) => SkipRequests.fromJson(doc.data() as Map<String, dynamic>))
  //       .toList();
  // }

  @override
  void onInit() {
    super.onInit();
    fetchProviderData();
  }
}
