import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../../config/theme/app_colour.dart';

class ConnectivityService extends GetxService {
  static ConnectivityService get to => Get.find();
  
  final Connectivity _connectivity = Connectivity();
  final InternetConnectionChecker _connectionChecker = InternetConnectionChecker();
  
  final RxBool isConnected = true.obs;
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  
  @override
  void onInit() {
    super.onInit();
    // Start listening
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(_checkStatus);
    // Initial check
    checkConnection();
  }
  
  Future<void> checkConnection() async {
    final result = await _connectivity.checkConnectivity();
    _checkStatus(result);
  }
  
  Future<void> _checkStatus(List<ConnectivityResult> results) async {
    // If no network connection
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      isConnected.value = false;
      _showOfflineBanner();
      return;
    }
    
    // Double check actual internet access
    final hasInternet = await _connectionChecker.hasConnection;
    if (hasInternet) {
      if (!isConnected.value) {
        isConnected.value = true;
        _showOnlineBanner();
      }
    } else {
      if (isConnected.value) {
        isConnected.value = false;
        _showOfflineBanner();
      }
    }
  }
  
  void _showOfflineBanner() {
    Get.closeAllSnackbars();
    Get.rawSnackbar(
      title: "Offline Mode",
      message: "You are operating offline. All changes will be synced once you reconnect.",
      backgroundColor: AppColors.overdue,
      icon: const Icon(Icons.wifi_off_outlined, color: Colors.white),
      duration: const Duration(days: 1), // Persistent until online
      isDismissible: false,
    );
  }
  
  void _showOnlineBanner() {
    Get.closeAllSnackbars();
    Get.rawSnackbar(
      title: "Back Online",
      message: "Connection restored. Syncing data...",
      backgroundColor: AppColors.success,
      icon: const Icon(Icons.wifi_outlined, color: Colors.white),
      duration: const Duration(seconds: 4),
    );
  }
  
  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}
