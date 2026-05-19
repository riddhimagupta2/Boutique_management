import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/utils/app_colours.dart';
import '../../../data/controller/auth_cont.dart';


class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('SILHOUETTE',
                    style: TextStyle(color: AppColors.gold,
                        fontSize: 13, letterSpacing: 4)),
                const SizedBox(height: 8),
                const Text('Welcome back',
                    style: TextStyle(color: Colors.white,
                        fontFamily: 'Cormorant', fontSize: 32,
                        fontWeight: FontWeight.w300)),
                const SizedBox(height: 32),

                // Email
                _buildField(
                  controller: controller.emailCtrl,
                  label: 'Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),

                // Password
                Obx(() => _buildField(
                  controller: controller.passwordCtrl,
                  label: 'Password',
                  obscure: controller.obscurePass.value,
                  suffix: IconButton(
                    onPressed: controller.togglePassword,
                    icon: Icon(controller.obscurePass.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                        color: Colors.white38, size: 18),
                  ),
                )),

                const SizedBox(height: 8),
                Obx(() => controller.errorMsg.value.isNotEmpty
                    ? Text(controller.errorMsg.value,
                    style: const TextStyle(color: Color(0xFFF87171), fontSize: 12))
                    : const SizedBox.shrink()),

                const SizedBox(height: 24),
                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.login,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.ink,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10))),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(strokeWidth: 2)
                        : const Text('Sign In',
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                  ),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label, bool obscure = false,
    TextInputType? keyboardType, Widget? suffix,
  }) =>
      TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white38, fontSize: 13),
          suffixIcon: suffix,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF2E3445))),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.gold)),
          fillColor: const Color(0xFF191D27),
          filled: true,
        ),
      );
}