import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/routing/app_routes.dart';
import '../../../data/repo/auth_repo.dart';

class AuthController extends GetxController {
  final AuthRepository _repository = AuthRepository();

  // Login controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Registration controllers
  final boutiqueNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final regEmailController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();
  final gstController = TextEditingController();
  final regPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final obscureRegPassword = true.obs;
  final obscureConfirmPassword = true.obs;
  
  final rememberMe = false.obs;
  final acceptTerms = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    
    boutiqueNameController.dispose();
    ownerNameController.dispose();
    regEmailController.dispose();
    phoneController.dispose();
    cityController.dispose();
    addressController.dispose();
    gstController.dispose();
    regPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleRegPassword() {
    obscureRegPassword.value = !obscureRegPassword.value;
  }

  void toggleConfirmPassword() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      await _repository.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      Get.offAllNamed(AppRoutes.shell);

      Get.snackbar(
        "Success",
        "Login Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Login Failed",
        e.message ?? "Something went wrong",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;

    if (!acceptTerms.value) {
      Get.snackbar("Error", "You must accept the terms & conditions to register");
      return;
    }

    if (regPasswordController.text != confirmPasswordController.text) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    try {
      isLoading.value = true;

      await _repository.register(
        boutiqueName: boutiqueNameController.text.trim(),
        ownerName: ownerNameController.text.trim(),
        email: regEmailController.text.trim(),
        phone: phoneController.text.trim(),
        city: cityController.text.trim(),
        address: addressController.text.trim(),
        gst: gstController.text.trim().isEmpty ? null : gstController.text.trim(),
        password: regPasswordController.text.trim(),
      );

      Get.offAllNamed(AppRoutes.shell);

      Get.snackbar(
        "Success",
        "Account Created Successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Registration Failed",
        e.message ?? "Something went wrong",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetPassword() async {
    if (emailController.text.trim().isEmpty) {
      Get.snackbar("Error", "Enter your email address to receive reset link");
      return;
    }

    try {
      await _repository.forgotPassword(emailController.text.trim());
      Get.snackbar("Success", "Password reset link sent to ${emailController.text.trim()}");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Failed to send reset link");
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  bool get isLoggedIn => _repository.currentUser != null;

  User? get currentUser => _repository.currentUser;

  Stream<User?> get authState => _repository.authState;
}
