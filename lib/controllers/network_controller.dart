import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';
import '../utils/components/no_internet_screen.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<void> _initializeConnectivity() async {
    try {
      final List<ConnectivityResult> results =
          await _connectivity.checkConnectivity();
      _updateConnectionStatus(results);
    } on PlatformException catch (e) {
      MySnackBar.showError(
        title: "Error",
        message: "Failed to check connectivity: ${e.message}",
      );
    }
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    ConnectivityResult result = ConnectivityResult.none;
    if (results.isNotEmpty) {
      result = results.firstWhere(
        (r) => r != ConnectivityResult.none,
        orElse: () => ConnectivityResult.none,
      );
    }

    _connectionStatus.value = result;

    if (result == ConnectivityResult.none) {
      if (Get.currentRoute != '/NoInternetScreen') {
        Get.to(
          () => const NoInternetScreen(),
          routeName: '/NoInternetScreen',
          transition: Transition.noTransition,
          duration: Duration.zero,
          popGesture: false,
        );
      }
    } else {
      if (Get.currentRoute == '/NoInternetScreen') {
        Get.back();
      }
    }
  }

  Future<bool> isConnected() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.any((element) => element != ConnectivityResult.none);
    } on PlatformException {
      return false;
    }
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}
