import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/data/models/user_model.dart';
import 'package:junk_removal_provider/features/auth/model/provider_model.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';
import 'package:junk_removal_provider/features/services/model/skip_data.dart';

class CurrentUserController extends GetxController {
  final ProviderRepository repository = ProviderRepository();

  Rx<ProviderModel?> providerModel = Rx<ProviderModel?>(null);
  Rx<UserModel?> userModel = Rx<UserModel?>(null);

  RxList<SkipData> skipSizes = <SkipData>[].obs;
  var isLoading = false.obs;

  Future<void> fetchProviderData() async {
    String providerId = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (providerId.isEmpty) return;

    // Fetch provider document
    DocumentSnapshot providerDoc = await FirebaseFirestore.instance
        .collection('providers')
        .doc(providerId)
        .get();

    // Convert document to ProviderModel
    providerModel.value = ProviderModel.fromJson({
      ...?providerDoc.data() as Map<String, dynamic>?,
      // 'skipRequests': skipRequests.map((e) => e.toJson()).toList(),
    }); 
    // calling fetchSkipHireDataByIds
    fetchSkipHireDataByIds(providerModel.value?.services?.skipServices ?? []);
  }

  Future<void> fetchUserById(String userId) async {
    DocumentSnapshot snapshot =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

    print('Opposite user data fetched');

    userModel.value = UserModel.fromJson({
      ...?snapshot.data() as Map<String, dynamic>?,
    });
  }

  Future<void> fetchSkipHireDataByIds(List<String> docIds) async {
    try {  
      final filteredIds = docIds.where((id) => id.trim().isNotEmpty).toList(); 
      if (filteredIds.isEmpty) {
        skipSizes.clear();
        return;
      }

      isLoading.value = true;

      final querySnapshot = await FirebaseFirestore.instance
          .collection('skipHireData')
          .where(FieldPath.documentId,
              whereIn: filteredIds) 
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Map the data to your model
        skipSizes.value = querySnapshot.docs
            .map((doc) => SkipData.fromJson(doc.data()))
            .toList(); 

        print('Fetched data for selected skip hire items: ${skipSizes.length}');
      } else {
        print('No data found for the selected document IDs.');
      }
    } catch (e, s) {
      print('Error fetching skip hire data: $e, $s');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchProviderData();
  }
}
