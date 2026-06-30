import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../controller/auth_cont.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A1410),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: [
                Container(
                  height: 260,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff2B2133),
                        Color(0xff1B1618),
                        Color(0xff17120F),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/images/logo.png", width: 90),
                      const SizedBox(height: 15),
                      Center(
                        child: Text(
                          "CREATE ACCOUNT",
                          style: GoogleFonts.montserrat(
                            color: const Color(0xffC8A24C),
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 200, // 👈 THIS creates overlap effect
                  left: 18,
                  right: 18,
                  child: Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: const Color(0xff201815),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.45),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: controller.registerFormKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              "Welcome",
                              style: GoogleFonts.cormorantGaramond(
                                fontSize: 38,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            "FULL NAME",
                            style: GoogleFonts.montserrat(
                              color: Colors.white60,
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 10),

                          CustomTextField(
                            controller: controller.nameController,
                            hint: "Full Name",
                            icon: Icons.person,
                          ),

                          const SizedBox(height: 10),
                          Text(
                            "EMAIL",
                            style: GoogleFonts.montserrat(
                              color: Colors.white60,
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 10),

                          CustomTextField(
                            controller: controller.emailController,
                            hint: "Email",
                            icon: Icons.email,
                          ),

                          const SizedBox(height: 10),
                          Text(
                            "PASSWORD",
                            style: GoogleFonts.montserrat(
                              color: Colors.white60,
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 10),

                          Obx(
                            () => CustomTextField(
                              controller: controller.passwordController,
                              hint: "Password",
                              icon: Icons.lock,
                              obscureText: controller.obscurePassword.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.obscurePassword.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: const Color(0xffD2A640),
                                ),
                                onPressed: controller.togglePassword,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                          Text(
                            "CONFIRM PASSWORD",
                            style: GoogleFonts.montserrat(
                              color: Colors.white60,
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 10),

                          Obx(
                            () => CustomTextField(
                              controller: controller.confirmPasswordController,
                              hint: "Confirm Password",
                              icon: Icons.lock,
                              obscureText:
                                  controller.obscureConfirmPassword.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.obscureConfirmPassword.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: const Color(0xffD2A640),
                                ),
                                onPressed: controller.toggleConfirmPassword,
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          CustomButton(
                            title: "REGISTER",
                            loading: controller.isLoading.value,
                            onPressed: controller.register,
                          ),

                          const SizedBox(height: 10),

                          Center(
                            child: TextButton(
                              onPressed: () => Get.toNamed('/login'),
                              child: RichText(
                                text: TextSpan(
                                  style: GoogleFonts.montserrat(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                  children: const [
                                    TextSpan(text: "Already have account? "),
                                    TextSpan(
                                      text: "Login",
                                      style: TextStyle(
                                        color: Color(0xffD2A640),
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
