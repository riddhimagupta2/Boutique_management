import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../core/validation/validators.dart';
import '../controller/auth_cont.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A1410),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Logo and Title
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Image.asset("assets/images/logo.png", width: 80, errorBuilder: (_, __, ___) => const Icon(Icons.store, size: 60, color: Color(0xffC8A24C))),
                      const SizedBox(height: 12),
                      Text(
                        "SILHOUETTE BOUTIQUE",
                        style: GoogleFonts.playfairDisplay(
                          color: const Color(0xffC8A24C),
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Register your premium boutique account",
                        style: GoogleFonts.poppins(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),

                // Card Containing the Multi-field Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xff201815),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.35),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: controller.registerFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Boutique Details",
                          style: GoogleFonts.playfairDisplay(
                            color: const Color(0xffC8A24C),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(color: Colors.white10),
                        const SizedBox(height: 15),

                        _buildFieldLabel("BOUTIQUE NAME"),
                        CustomTextField(
                          controller: controller.boutiqueNameController,
                          hint: "Enter Boutique Name",
                          icon: Icons.store_outlined,
                          validator: (v) => Validators.name(v, fieldName: 'Boutique Name'),
                        ),
                        const SizedBox(height: 18),

                        _buildFieldLabel("OWNER NAME"),
                        CustomTextField(
                          controller: controller.ownerNameController,
                          hint: "Enter Owner's Full Name",
                          icon: Icons.person_outline,
                          validator: (v) => Validators.name(v, fieldName: 'Owner Name'),
                        ),
                        const SizedBox(height: 18),

                        _buildFieldLabel("EMAIL ADDRESS"),
                        CustomTextField(
                          controller: controller.regEmailController,
                          hint: "Enter Email Address",
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 18),

                        _buildFieldLabel("PHONE NUMBER"),
                        CustomTextField(
                          controller: controller.phoneController,
                          hint: "Enter 10-Digit Mobile",
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: Validators.phone,
                        ),
                        const SizedBox(height: 18),

                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFieldLabel("CITY"),
                                  CustomTextField(
                                    controller: controller.cityController,
                                    hint: "City",
                                    icon: Icons.location_city_outlined,
                                    validator: (v) => Validators.required(v, 'City'),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFieldLabel("GSTIN (OPTIONAL)"),
                                  CustomTextField(
                                    controller: controller.gstController,
                                    hint: "GST Number",
                                    icon: Icons.receipt_long_outlined,
                                    validator: Validators.gst,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        _buildFieldLabel("ADDRESS"),
                        CustomTextField(
                          controller: controller.addressController,
                          hint: "Enter Boutique Full Address",
                          icon: Icons.map_outlined,
                          validator: (v) => Validators.required(v, 'Address'),
                        ),
                        const SizedBox(height: 24),

                        Text(
                          "Security Settings",
                          style: GoogleFonts.playfairDisplay(
                            color: const Color(0xffC8A24C),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(color: Colors.white10),
                        const SizedBox(height: 15),

                        _buildFieldLabel("PASSWORD"),
                        Obx(
                          () => CustomTextField(
                            controller: controller.regPasswordController,
                            hint: "Min 8 chars, 1 upper, 1 spec",
                            icon: Icons.lock_outline,
                            obscureText: controller.obscureRegPassword.value,
                            validator: Validators.password,
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.obscureRegPassword.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: Colors.white54,
                              ),
                              onPressed: controller.toggleRegPassword,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        _buildFieldLabel("CONFIRM PASSWORD"),
                        Obx(
                          () => CustomTextField(
                            controller: controller.confirmPasswordController,
                            hint: "Re-enter password",
                            icon: Icons.lock_outline,
                            obscureText: controller.obscureConfirmPassword.value,
                            validator: (v) {
                              if (v != controller.regPasswordController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.obscureConfirmPassword.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: Colors.white54,
                              ),
                              onPressed: controller.toggleConfirmPassword,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Terms & Conditions Checkbox
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(
                              () => Checkbox(
                                value: controller.acceptTerms.value,
                                onChanged: (val) {
                                  if (val != null) {
                                    controller.acceptTerms.value = val;
                                  }
                                },
                                activeColor: const Color(0xffD2A640),
                                checkColor: Colors.black,
                                side: const BorderSide(color: Colors.white38),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4.0),
                                child: Text(
                                  "I accept the terms and conditions for managing Boutique data.",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        // Register Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: Obx(
                            () => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffE0AF3D),
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28),
                                ),
                              ),
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.register,
                              child: controller.isLoading.value
                                  ? const CircularProgressIndicator(color: Colors.black)
                                  : Text(
                                      "Create Account",
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Center(
                          child: TextButton(
                            onPressed: () => Get.back(),
                            child: RichText(
                              text: TextSpan(
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                                children: const [
                                  TextSpan(text: "Already have an account? "),
                                  TextSpan(
                                    text: "Login",
                                    style: TextStyle(
                                      color: Color(0xffD2A640),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 2.0),
      child: Text(
        label,
        style: GoogleFonts.montserrat(
          color: Colors.white60,
          fontSize: 10,
          letterSpacing: 1.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
