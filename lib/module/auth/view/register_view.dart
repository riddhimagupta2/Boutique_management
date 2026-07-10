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

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Logo and Title
                    Center(
                      child: Column(
                        children: [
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
                              fontSize: 20.sp,
                              letterSpacing: 2,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "Register your premium boutique account",
                            style: AppTextStyles.small(context).copyWith(
                              color: Colors.white54,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 30.h),

                    // Card Containing the Multi-field Form
                    Container(
                      padding: EdgeInsets.all(24.r),
                      decoration: BoxDecoration(
                        color: AppColors.inkLight,
                        borderRadius: BorderRadius.circular(AppSizes.radiusL.r),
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
                              style: AppTextStyles.display(context).copyWith(
                                color: AppColors.primary,
                                fontSize: 18.sp,
                              ),
                            ),
                            const Divider(color: Colors.white10),
                            SizedBox(height: 15.h),

                            _buildFieldLabel(context, "BOUTIQUE NAME"),
                            CustomTextField(
                              controller: controller.boutiqueNameController,
                              hint: "Enter Boutique Name",
                              icon: Icons.store_outlined,
                              validator: (v) => Validators.name(v, fieldName: 'Boutique Name'),
                              isDarkBackground: true,
                            ),
                            SizedBox(height: 18.h),

                            _buildFieldLabel(context, "OWNER NAME"),
                            CustomTextField(
                              controller: controller.ownerNameController,
                              hint: "Enter Owner's Full Name",
                              icon: Icons.person_outline,
                              validator: (v) => Validators.name(v, fieldName: 'Owner Name'),
                              isDarkBackground: true,
                            ),
                            SizedBox(height: 18.h),

                            _buildFieldLabel(context, "EMAIL ADDRESS"),
                            CustomTextField(
                              controller: controller.regEmailController,
                              hint: "Enter Email Address",
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: Validators.email,
                              isDarkBackground: true,
                            ),
                            SizedBox(height: 18.h),

                            _buildFieldLabel(context, "PHONE NUMBER"),
                            CustomTextField(
                              controller: controller.phoneController,
                              hint: "Enter 10-Digit Mobile",
                              icon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              validator: Validators.phone,
                              isDarkBackground: true,
                            ),
                            SizedBox(height: 18.h),

                            Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel(context, "CITY"),
                                      CustomTextField(
                                        controller: controller.cityController,
                                        hint: "City",
                                        icon: Icons.location_city_outlined,
                                        validator: (v) => Validators.required(v, 'City'),
                                        isDarkBackground: true,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel(context, "GSTIN (OPTIONAL)"),
                                      CustomTextField(
                                        controller: controller.gstController,
                                        hint: "GST Number",
                                        icon: Icons.receipt_long_outlined,
                                        validator: Validators.gst,
                                        isDarkBackground: true,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 18.h),

                            _buildFieldLabel(context, "ADDRESS"),
                            CustomTextField(
                              controller: controller.addressController,
                              hint: "Enter Boutique Full Address",
                              icon: Icons.map_outlined,
                              validator: (v) => Validators.required(v, 'Address'),
                              isDarkBackground: true,
                            ),
                            SizedBox(height: 24.h),

                            Text(
                              "Security Settings",
                              style: AppTextStyles.display(context).copyWith(
                                color: AppColors.primary,
                                fontSize: 18.sp,
                              ),
                            ),
                            const Divider(color: Colors.white10),
                            SizedBox(height: 15.h),

                            _buildFieldLabel(context, "PASSWORD"),
                            Obx(
                              () => CustomTextField(
                                controller: controller.regPasswordController,
                                hint: "Min 8 chars, 1 upper, 1 spec",
                                icon: Icons.lock_outline,
                                obscureText: controller.obscureRegPassword.value,
                                validator: Validators.password,
                                isDarkBackground: true,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    controller.obscureRegPassword.value
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: Colors.white54,
                                    size: 20.sp,
                                  ),
                                  onPressed: controller.toggleRegPassword,
                                ),
                              ),
                            ),
                            SizedBox(height: 18.h),

                            _buildFieldLabel(context, "CONFIRM PASSWORD"),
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
                                isDarkBackground: true,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    controller.obscureConfirmPassword.value
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: Colors.white54,
                                    size: 20.sp,
                                  ),
                                  onPressed: controller.toggleConfirmPassword,
                                ),
                              ),
                            ),
                            SizedBox(height: 20.h),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Obx(
                                  () => SizedBox(
                                    width: 24.w,
                                    height: 24.h,
                                    child: Checkbox(
                                      value: controller.acceptTerms.value,
                                      onChanged: (val) {
                                        if (val != null) {
                                          controller.acceptTerms.value = val;
                                        }
                                      },
                                      activeColor: AppColors.primary,
                                      checkColor: AppColors.ink,
                                      side: const BorderSide(color: Colors.white38),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    "I accept the terms and conditions for managing Boutique data.",
                                    style: AppTextStyles.body(context).copyWith(
                                      color: Colors.white70,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 25.h),

                            Obx(
                              () => CustomButton(
                                title: "Create Account",
                                loading: controller.isLoading.value,
                                onPressed: controller.register,
                              ),
                            ),

                            SizedBox(height: 20.h),

                            Center(
                              child: TextButton(
                                onPressed: () => Get.back(),
                                child: RichText(
                                  text: TextSpan(
                                    style: AppTextStyles.body(context).copyWith(
                                      color: Colors.white70,
                                      fontSize: 13.sp,
                                    ),
                                    children: const [
                                      TextSpan(text: "Already have an account? "),
                                      TextSpan(
                                        text: "Login",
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
                    SizedBox(height: 30.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(BuildContext context, String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0.h, left: 2.0.w),
      child: Text(
        label,
        style: AppTextStyles.caption(context).copyWith(
          color: Colors.white60,
          fontSize: 10.sp,
        ),
      ),
    );
  }
}
