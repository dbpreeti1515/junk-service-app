import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../utils/components/snackbar/my_snackbar.dart';
import '../../../utils/routing/router.dart';


class ServiceDetailController extends GetxController {
  final ProviderRepository repository = ProviderRepository();
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  RxMap<String, List<String>> countyToRoutingMap = <String, List<String>>{}.obs;
  RxList<String> selectedCounties = <String>[].obs;
  RxMap<String, List<String>> selectedRoutingKeys =
      <String, List<String>>{}.obs;
  RxBool isNationwide = false.obs;
  RxInt dropdownKey = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadCountyData();
  }

  Future<void> loadCountyData() async {
    final jsonString = await rootBundle.loadString('assets/json/county.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    countyToRoutingMap.value = {
      for (var entry in jsonMap.entries)
        entry.key: List<String>.from(entry.value)
    };
  }

  void toggleCounty(String county) {
    // If nationwide is selected, uncheck it before adding a county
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

  Future<void> saveServiceDetails(BuildContext context) async {
    // Validation 1 & 2: Check if selections are valid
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
        // Convert selectedRoutingKeys RxMap<String, List<String>> to Map<String, List<String>>
        List<Map<String, dynamic>> routingKeyList = selectedCounties.map((county) {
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

      await repository.saveServiceDetails(uid: uid, serviceDetails: data);

      Get.toNamed(AppRouter.docUpload);

      MySnackBar.showSuccess(
          title: 'Success', message: 'Service Details Saved Successfully');
      print('Service details saved: $data');
    } catch (e) {
      print('Failed to save service details: $e');
    } finally {
      context.loaderOverlay.hide();
    }
  }
}


// Example
// {
// "nationwide": false,
// "routingKey": [
// {
// "countyName": "Galway",
// "keys": ["H91", "H92"]
// },
// {
// "countyName": "Limerick",
// "keys": ["V31", "V35"]
// }
// ]
// }
