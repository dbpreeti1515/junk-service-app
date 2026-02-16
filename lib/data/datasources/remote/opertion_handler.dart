import 'dart:async';
import 'dart:developer';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/components/snackbar/app_snackbar.dart';

/// Result wrapper for unified success/error handling
class Result<T> {
  final T? data;
  final String? error;

  Result._({this.data, this.error});

  factory Result.success(T data) => Result._(data: data);
  factory Result.failure(String error) => Result._(error: error);

  bool get isSuccess => data != null;
  bool get isFailure => error != null;
}

/// A unified handler for API and Firebase operations
class UnifiedOperationHandler {
  static final UnifiedOperationHandler _instance =
      UnifiedOperationHandler._internal();

  UnifiedOperationHandler._internal();

  factory UnifiedOperationHandler() => _instance;

  /// Log utility
  void _log(String message) {
    log(message, name: "UnifiedOperationHandler");
  }

  /// Handle errors by logging and showing a snackbar
  void _handleError(
    BuildContext context,
    Object error,
    StackTrace stackTrace,
    RxString errorMessage,
  ) {
    errorMessage.value = error.toString();

    if (context.mounted) {
      AppSnackbar.showSnackbar(
        context: context,
        title: "Error",
        type: SnackbarType.error,
        message: errorMessage.value,
      );
    }
    _log("Error: $error\nStackTrace: $stackTrace");
  }

  /// Check for internet connectivity
  Future<bool> _isConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult
        .any((element) => element != ConnectivityResult.none);
  }

  /// Generic operation handler with retry and timeout support
  Future<Result<T>> execute<T>({
    required BuildContext context,
    required Future<T> Function() operation,
    required RxBool isLoading,
    required RxString errorMessage,
    int retries = 0,
    Duration timeout = const Duration(seconds: 30),
    bool checkConnectivity = true,
    void Function(T result)? onSuccess,
    void Function(Object error, StackTrace stackTrace)? onError,
  }) async {
    try {
      if (checkConnectivity && !await _isConnected()) {
        const noInternetMessage = "Please check your internet connection.";
        AppSnackbar.showSnackbar(
          context: context,
          title: "No Internet",
          type: SnackbarType.error,
          message: noInternetMessage,
        );
        return Result.failure(noInternetMessage);
      }

      isLoading.value = true;

      int attempt = 0;
      while (true) {
        attempt++;
        try {
          final result = await operation().timeout(timeout);
          onSuccess?.call(result);
          return Result.success(result);
        } catch (e) {
          if (attempt > retries) rethrow;
          _log("Retry $attempt for operation...");
          await Future.delayed(const Duration(seconds: 2));
        }
      }
    } catch (error, stackTrace) {
      onError?.call(error, stackTrace);
      _handleError(context, error, stackTrace, errorMessage);
      return Result.failure(error.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
