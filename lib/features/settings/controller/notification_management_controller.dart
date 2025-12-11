import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../controllers/current_user_controller.dart';

class NotificationManagementController extends GetxController {
  final CurrentUserController _currentUserController = Get.find();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxBool pushNotifications = false.obs;
  RxBool availableBids = false.obs;
  RxBool bidConfirmations = false.obs;
  RxBool isUpdating = false.obs;

  String get _providerId =>
      _currentUserController.providerModel.value?.authInfo?.userId ?? '';

  @override
  void onInit() {
    super.onInit();
    _hydrateFromProvider();
  }

  void _hydrateFromProvider() {
    final provider = _currentUserController.providerModel.value;
    pushNotifications.value = provider?.isPushNotificationEnabled ?? false;
    availableBids.value = provider?.isAvailableJobsEnabled ?? false;
    bidConfirmations.value = provider?.isBidConfirmEnabled ?? false;
  }

  Future<void> _updateField(String key, bool value) async {
    if (_providerId.isEmpty) return;
    try {
      isUpdating.value = true;
      await _firestore
          .collection('providers')
          .doc(_providerId)
          .set({key: value}, SetOptions(merge: true));
    } finally {
      isUpdating.value = false;
    }
  }

  Future<void> togglePushNotifications(bool value) async {
    pushNotifications.value = value;
    await _updateField('isPushNotificationEnabled', value);
  }

  Future<void> toggleAvailableBids(bool value) async {
    availableBids.value = value;
    await _updateField('isAvailableJobsEnabled', value);
  }

  Future<void> toggleBidConfirmations(bool value) async {
    bidConfirmations.value = value;
    // Keep alignment with provider model field
    await _updateField('isBidConfirmEnabled', value);
  }
}

