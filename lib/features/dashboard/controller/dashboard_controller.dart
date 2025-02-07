import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';
import '../../auth/model/provider_model.dart';

class DashboardController extends GetxController {
  final ProviderRepository providerRepository = ProviderRepository();
  static DashboardController get instance=> Get.find();

  var providerModel = Rxn<ProviderModel>();
  RxBool isLoading = true.obs;
  RxString companyName = ''.obs; // ✅ Store Company Name Here

  Future<void> fetchProvider(String uid) async {
    isLoading.value = true;

    try {
      var document = await FirebaseFirestore.instance.collection('providers').doc(uid).get();

      if (document.exists) {
        // Print raw JSON to debug any issues
        // print("Raw Firestore Data: ${document.data()}");

        providerModel.value = ProviderModel.fromJson(document.data()!);
        // print("Parsed Provider Data: ${providerModel.value!.toJson()}");

        // ✅ Store company name in the variable
        companyName.value = providerModel.value!.businessInfo?.companyName ?? "Unknown Company";

        // Example: Printing specific fields
        print("Provider Name: ${companyName.value}");
        print("Services: ${providerModel.value!.services}");
      } else {
        print("No provider data found.");
      }
    } catch (e) {
      print("Error fetching provider data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
