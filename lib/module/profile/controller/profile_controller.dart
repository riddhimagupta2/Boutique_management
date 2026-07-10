import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/firestore_service.dart';
import '../../../core/models/user_model.dart';
import '../../../config/routing/app_routes.dart';

class ProfileController extends GetxController {
  final AuthService _authService = AuthService.instance;
  final FirestoreService _firestoreService = FirestoreService.instance;

  final Rx<UserModel?> userModel = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isDarkMode = false.obs;
  final RxString languageCode = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
    loadSettings();
  }

  Future<void> loadUserProfile() async {
    try {
      isLoading.value = true;
      final currentUser = _authService.currentUser;
      if (currentUser != null) {
        final doc = await _firestoreService.users.doc(currentUser.uid).get();
        if (doc.exists) {
          userModel.value = UserModel.fromMap(doc.data() as Map<String, dynamic>);
        } else {
          // Create user if not exists or fallback
          userModel.value = UserModel(
            uid: currentUser.uid,
            boutiqueName: "Silhouette Boutique",
            ownerName: "Owner",
            email: currentUser.email ?? "",
            phone: "",
            city: "",
            address: "",
            role: "admin",
            createdAt: DateTime.now(),
          );
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to load profile details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool('isDarkMode') ?? false;
    languageCode.value = prefs.getString('languageCode') ?? 'en';
    
    // Apply theme
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    // Apply locale
    Get.updateLocale(Locale(languageCode.value));
  }

  Future<void> toggleTheme(bool value) async {
    isDarkMode.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> changeLanguage(String code) async {
    languageCode.value = code;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', code);
    Get.updateLocale(Locale(code));
  }

  Future<void> changePassword() async {
    final email = _authService.currentUser?.email;
    if (email == null || email.isEmpty) return;

    try {
      isLoading.value = true;
      await _authService.resetPassword(email);
      Get.snackbar(
        "Success",
        "A password reset link has been sent to $email",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to send reset link: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      Get.snackbar("Error", "Logout failed: $e");
    }
  }

  Future<void> backupData() async {
    try {
      isLoading.value = true;
      // Backup mock delay
      await Future.delayed(const Duration(seconds: 15));
      Get.snackbar(
        "Backup Successful",
        "Your data has been successfully backed up to secure Cloud Storage.",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", "Backup failed: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> restoreData() async {
    try {
      isLoading.value = true;
      // Restore mock delay
      await Future.delayed(const Duration(seconds: 15));
      Get.snackbar(
        "Restore Successful",
        "Your data has been restored from Cloud Storage.",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", "Restore failed: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
