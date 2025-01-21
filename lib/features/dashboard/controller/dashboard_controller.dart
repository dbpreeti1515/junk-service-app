import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/repositories/provider_repository.dart';

import '../../auth/model/provider_model.dart';

class DashboardController extends GetxController {
  final ProviderRepository providerRepository = ProviderRepository();
  var providerModel = Rxn<ProviderModel>();
  RxBool isLoading = true.obs;

  Future<void> fetchProvider(String uid) async {
    isLoading.value = true;

    try {
      providerModel.value = await providerRepository.fetchProviderData(uid);
    } finally {
      isLoading.value = false;
    }
  }
}
