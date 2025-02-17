import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/components/snackbar/app_snackbar.dart';
import 'package:junk_removal_provider/utils/components/snackbar/my_snackbar.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeConnectivity();
    _connectivitySubscription =
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      _updateConnectionStatus(result);
    } as void Function(Object event)?) as StreamSubscription<ConnectivityResult>;
  }

  // Initialize connectivity at startup
  Future<void> _initializeConnectivity() async {
    try {
      final ConnectivityResult result = (await _connectivity.checkConnectivity()) as ConnectivityResult;
      _updateConnectionStatus(result); // Update status at startup
    } on PlatformException catch (e) {
      MySnackBar.showError(
        title: "Error",
        message: "Failed to check connectivity: ${e.message}",
      );
    }
  }

  // Update the connection status and display a snackbar if there's no connection
  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    _connectionStatus.value = result;
    if (result == ConnectivityResult.none) {
      MySnackBar.showError(title: "No Internet Connection");
    }
  }

  // Check internet connection status (useful for manual checks)
  Future<bool> isConnected() async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result != ConnectivityResult.none;
    } on PlatformException {
      return false;
    }
  }

  // Dispose of the connectivity listener when the controller is closed
  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}
