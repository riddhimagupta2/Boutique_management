import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_size.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../core/validation/validators.dart';
import '../controller/auth_cont.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Header Logo and Title
                  Icon(
                    Icons.content_cut_outlined,
                    size: 72.sp,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "SILHOUETTE BOUTIQUE",
                    style: AppTextStyles.display(context).copyWith(
                      color: AppColors.primary,
                      fontSize: 22.sp,
                      letterSpacing: 3,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    "Premium Stitching & Couture House",
                    style: AppTextStyles.small(context).copyWith(
                      color: Colors.white54,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 35.h),

                  // Login Form Card
                  Container(
                    padding: EdgeInsets.all(28.r),
                    decoration: BoxDecoration(
                      color: AppColors.inkLight,
                      borderRadius: BorderRadius.circular(AppSizes.radiusL.r),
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
                              "Welcome Back",
                              style: AppTextStyles.display(context).copyWith(
                                fontSize: 32.sp,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 30.h),

                          Text(
                            "EMAIL",
                            style: AppTextStyles.caption(context).copyWith(
                              color: Colors.white60,
                              fontSize: 11.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            controller: controller.emailController,
                            hint: "Email",
                            icon: Icons.email,
                            validator: Validators.email,
                            isDarkBackground: true,
                          ),
                          SizedBox(height: 20.h),

                          Text(
                            "PASSWORD",
                            style: AppTextStyles.caption(context).copyWith(
                              color: Colors.white60,
                              fontSize: 11.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Obx(
                            () => CustomTextField(
                              controller: controller.passwordController,
                              hint: "Password",
                              icon: Icons.lock,
                              obscureText: controller.obscurePassword.value,
                              validator: Validators.password,
                              isDarkBackground: true,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.obscurePassword.value
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.white54,
                                  size: 20.sp,
                                ),
                                onPressed: controller.togglePassword,
                              ),
                            ),
                          ),
                          SizedBox(height: 15.h),

                          Row(
                            children: [
                              Obx(
                                () => SizedBox(
                                  width: 24.w,
                                  height: 24.h,
                                  child: Checkbox(
                                    value: controller.rememberMe.value,
                                    onChanged: (val) {
                                      if (val != null) {
                                        controller.rememberMe.value = val;
                                      }
                                    },
                                    activeColor: AppColors.primary,
                                    checkColor: AppColors.ink,
                                    side: const BorderSide(color: Colors.white38),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                "Remember me",
                                style: AppTextStyles.body(context).copyWith(
                                  color: Colors.white60,
                                  fontSize: 13.sp,
                                ),
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: controller.resetPassword,
                                child: Text(
                                  "Forgot password?",
                                  style: AppTextStyles.body(context).copyWith(
                                    color: AppColors.primary,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),

                          Obx(
                            () => CustomButton(
                              title: "Sign In",
                              loading: controller.isLoading.value,
                              onPressed: controller.login,
                            ),
                          ),
                          SizedBox(height: 20.h),

                          Center(
                            child: TextButton(
                              onPressed: () => Get.toNamed('/register'),
                              child: RichText(
                                text: TextSpan(
                                  style: AppTextStyles.body(context).copyWith(
                                    color: Colors.white70,
                                    fontSize: 13.sp,
                                  ),
                                  children: const [
                                    TextSpan(text: "Don't have an account? "),
                                    TextSpan(
                                      text: "Request Access",
                                      style: TextStyle(
                                        color: AppColors.primary,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
