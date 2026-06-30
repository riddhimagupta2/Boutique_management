import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/routing/app_routes.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    // ✅ onInit mein karo — onReady se pehle
    Future.delayed(const Duration(seconds: 2), _navigate);
  }

  Future<void> _navigate() async {
    try {
      debugPrint('🔥 Splash: checking auth...');

      final User? user = await FirebaseAuth.instance
          .authStateChanges()
          .first
          .timeout(const Duration(seconds: 5), onTimeout: () => null);

      debugPrint('🔥 Splash: user = $user');

      if (user != null) {
        debugPrint('✅ Going to DASHBOARD');
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        debugPrint('✅ Going to LOGIN');
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      debugPrint('❌ Splash error: $e');
      Get.offAllNamed(AppRoutes.login);
    }
  }
}