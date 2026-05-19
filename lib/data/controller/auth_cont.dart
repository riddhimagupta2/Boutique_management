import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/auth_service.dart';


class AuthController extends GetxController {
  final AuthService _auth = Get.find();

  final emailCtrl    = TextEditingController();
  final passwordCtrl = TextEditingController();
  final isLoading    = false.obs;
  final errorMsg     = ''.obs;
  final obscurePass  = true.obs;

  Future<void> login() async {
    if (emailCtrl.text.isEmpty || passwordCtrl.text.isEmpty) {
      errorMsg.value = 'Please enter email and password';
      return;
    }
    isLoading.value = true;
    errorMsg.value  = '';
    final err = await _auth.login(emailCtrl.text.trim(), passwordCtrl.text);
    isLoading.value = false;
    if (err != null) errorMsg.value = err;
  }

  void logout() => _auth.logout();
  void togglePassword() => obscurePass.value = !obscurePass.value;

  @override
  void onClose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}