import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../core/validation/validators.dart';
import '../controller/auth_cont.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A1410),
      body: SingleChildScrollView(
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
                    Text(
                      "BOUTIQUE",
                      style: GoogleFonts.montserrat(
                        letterSpacing: 5,
                        color: const Color(0xffC8A24C),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 200,
                left: 18,
                right: 18,
                child: Container(
                  padding: const EdgeInsets.all(28),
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
                    key: controller.loginFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "Welcome back",
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 38,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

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
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 25),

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
                            validator: Validators.password,
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.obscurePassword.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: Colors.white54,
                              ),
                              onPressed: controller.togglePassword,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        Row(
                          children: [
                            Obx(
                              () => Checkbox(
                                value: controller.rememberMe.value,
                                onChanged: (val) {
                                  if (val != null) {
                                    controller.rememberMe.value = val;
                                  }
                                },
                                activeColor: const Color(0xffD2A640),
                                checkColor: Colors.black,
                                side: const BorderSide(color: Colors.white38),
                              ),
                            ),
                            const Text(
                              "Remember me",
                              style: TextStyle(color: Colors.white60),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: controller.resetPassword,
                              child: const Text(
                                "Forgot password?",
                                style: TextStyle(color: Color(0xffD2A640)),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          width: double.infinity,
                          height: 58,
                          child: Obx(
                            () => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffE0AF3D),
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.login,
                              child: controller.isLoading.value
                                  ? const CircularProgressIndicator()
                                  : Text(
                                      "Sign In",
                                      style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        Center(
                          child: TextButton(
                            onPressed: () => Get.toNamed('/register'),
                            child: RichText(
                              text: TextSpan(
                                style: GoogleFonts.montserrat(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                                children: const [
                                  TextSpan(text: "Don't have an account? "),
                                  TextSpan(
                                    text: "Request Access",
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
    );
  }
}
