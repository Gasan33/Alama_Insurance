import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// A GetX service for monitoring internet connectivity changes.
class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late final StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;
  final RxDouble containerHeight = 0.0.obs;

  /// Current connection status getter
  ConnectivityResult get status => _connectionStatus.value;

  @override
  void onInit() {
    super.onInit();
    _initializeConnectivity();

    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((results) {
      if (results.isEmpty || results.every((r) => r == ConnectivityResult.none)) {
        _updateConnectionStatus(ConnectivityResult.none);
      } else {
        // Prioritize Wi-Fi over mobile if both exist
        final result = results.contains(ConnectivityResult.wifi)
            ? ConnectivityResult.wifi
            : results.first;
        _updateConnectionStatus(result);
      }
    });
  }

  /// Initial connection check when the app starts
  Future<void> _initializeConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _updateConnectionStatus(result.first);
    } on PlatformException catch (e) {
      debugPrint("⚠️ Connectivity check failed: $e");
      _updateConnectionStatus(ConnectivityResult.none);
    }
  }

  /// Updates UI and state based on connectivity
  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    _connectionStatus.value = result;

    if (result == ConnectivityResult.none) {
      containerHeight.value = 56;
      debugPrint("📡 No internet connection");
      // Optional: show a persistent warning snackbar/banner here
    } else {
      containerHeight.value = 0;
      debugPrint("✅ Connected via ${result.name}");
      // Optional: remove snackbars or show a success message
    }
  }

  /// Public method to manually check connection
  Future<bool> isConnected() async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result.first != ConnectivityResult.none;
    } on PlatformException catch (_) {
      return false;
    }
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}
