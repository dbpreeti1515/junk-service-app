import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/controller/bid_screen_controller.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../controllers/current_user_controller.dart';
import '../../../data/notification/services/notification_services.dart';
import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../auth/model/provider_model.dart';

class UpdateServiceDetailController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String uid = FirebaseAuth.instance.currentUser!.uid;
  final BidScreenController bidScreenController =
      Get.put(BidScreenController());
  final CurrentUserController currentUserController = Get.find();

  RxMap<String, List<String>> countyToRoutingMap = <String, List<String>>{}.obs;
  RxList<String> selectedCounties = <String>[].obs;
  RxMap<String, List<String>> selectedRoutingKeys =
      <String, List<String>>{}.obs;
  RxBool isNationwide = false.obs;
  RxInt dropdownKey = 0.obs;

  Rxn<ServiceDetails> serviceDetailsModel = Rxn<ServiceDetails>();

  @override
  void onInit() {
    super.onInit();
    loadCountyData();
    fetchExistingServiceDetails();
  }

  Future<void> loadCountyData() async {
    final jsonString = await rootBundle.loadString('assets/json/county.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    countyToRoutingMap.value = {
      for (var entry in jsonMap.entries)
        entry.key: List<String>.from(entry.value)
    };
  }

  Future<void> fetchExistingServiceDetails() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('providers')
          .doc(uid)
          .get();
      if (doc.exists) {
        final data = doc.data();
        if (data != null && data['serviceDetails'] != null) {
          final serviceDetails =
              ServiceDetails.fromJson(data['serviceDetails']);
          serviceDetailsModel.value = serviceDetails;

          isNationwide.value = serviceDetails.nationwide ?? false;

          List<String> loadedCounties = [];
          Map<String, List<String>> loadedRoutingKeys = {};

          if (serviceDetails.routingKey != null) {
            for (var routingEntry in serviceDetails.routingKey!) {
              final countyName = routingEntry.countyName;
              final keys = routingEntry.keys ?? [];
              if (countyName != null) {
                loadedCounties.add(countyName);
                loadedRoutingKeys[countyName] = keys;
              }
            }
          }

          selectedCounties.value = loadedCounties;
          selectedRoutingKeys.value = loadedRoutingKeys;
          dropdownKey.value++;
        }
      }
    } catch (e) {
      print('Failed to fetch existing service details: $e');
    }
  }

  void toggleCounty(String county) {
    if (isNationwide.value) {
      isNationwide.value = false;
    }
    if (!selectedCounties.contains(county)) {
      selectedCounties.add(county);
      selectedRoutingKeys[county] = [];
      dropdownKey.value++;
    }
  }

  void clearCounty(String county) {
    selectedCounties.remove(county);
    selectedRoutingKeys.remove(county);
    dropdownKey.value++;
  }

  void toggleRoutingKey(String county, String eircode) {
    final keys = selectedRoutingKeys[county] ?? [];
    if (keys.contains(eircode)) {
      keys.remove(eircode);
    } else {
      keys.add(eircode);
    }
    selectedRoutingKeys[county] = keys;
  }

  List<String> getAvailableRoutingKeys(String county) {
    return countyToRoutingMap[county] ?? [];
  }

  void toggleNationwide(bool? value) {
    isNationwide.value = value ?? false;
    if (isNationwide.value) {
      selectedCounties.clear();
      selectedRoutingKeys.clear();
      dropdownKey.value++;
    }
  }

  Future<void> updateServiceDetails(BuildContext context) async {
    if (!isNationwide.value) {
      if (selectedCounties.isEmpty) {
        MySnackBar.showWarning(
          title: 'Nope!',
          message: 'Please select at least one county or nationwide option.',
        );
        return;
      }
      for (final county in selectedCounties) {
        final selectedEircodes = selectedRoutingKeys[county] ?? [];
        if (selectedEircodes.isEmpty) {
          MySnackBar.showWarning(
            title: 'Nope!',
            message: 'Please select at least one eircode for $county.',
          );
          return;
        }
      }
    }

    try {
      context.loaderOverlay.show();

      Map<String, dynamic> data;

      if (isNationwide.value) {
        data = {
          'nationwide': true,
          'routingKey': [],
        };
      } else {
        List<Map<String, dynamic>> routingKeyList =
            selectedCounties.map((county) {
          return {
            'countyName': county,
            'keys': selectedRoutingKeys[county] ?? [],
          };
        }).toList();

        data = {
          'nationwide': false,
          'routingKey': routingKeyList,
        };
      }

      // Merge with existing serviceDetails if any
      final docRef = _firestore.collection('providers').doc(uid);
      await docRef.set({
        'serviceDetails': data,
      }, SetOptions(merge: true));

      // Refresh the providerModel
      final updatedDoc = await docRef.get();
      if (updatedDoc.exists) {
        final updatedData = updatedDoc.data();
        if (updatedData != null) {
          final updatedProvider = ProviderModel.fromJson(updatedData);
          currentUserController.providerModel.value = updatedProvider;

          // Subscribe to routing key topics
          List<String> allRoutingKeys = [];
          if (updatedProvider.serviceDetails != null &&
              updatedProvider.serviceDetails!.routingKey != null) {
            for (var rk in updatedProvider.serviceDetails!.routingKey!) {
              allRoutingKeys.addAll(rk.keys ?? []);
            }
            NotificationService().subscribeToRoutingKeyTopics(allRoutingKeys);
            print("Subscribed to routing keys: $allRoutingKeys");
          }
        }
      }

      bidScreenController.fetchJunkRemovalBids(uid);
      bidScreenController.fetchSkipRequests(uid);

      Get.back();

      MySnackBar.showSuccess(
          title: 'Success', message: 'Service Details Updated Successfully');
      print('Service details saved successfully');
    } catch (e) {
      print('Failed to save service details: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
