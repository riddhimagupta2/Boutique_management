import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../core/widgets/section.dart';
import '../controller/customer_cont.dart';

class CustomerFormView extends GetView<CustomerController> {
  const CustomerFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Obx(() => Text(
          controller.isEditing.value ? 'Edit Customer' : 'New Customer',
          style: AppTextStyles.display(context).copyWith(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold, color: AppColors.ink),
        )),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
      ),
      body: Form(
        key: controller.formKey,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Basic Info ───────────────────────────────────────────────
                  const SectionHeader(title: 'BASIC INFO'),
                  SizedBox(height: 12.h),

                  CustomTextField(
                    controller: controller.nameCtrl,
                    labelText: 'Full Name',
                    icon: Icons.person_outline,
                    validator: (v) =>
                    v == null || v.isEmpty ? 'Name is required' : null,
                  ),
                  SizedBox(height: 14.h),

                  CustomTextField(
                    controller: controller.mobileCtrl,
                    labelText: 'Mobile Number',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Mobile is required';
                      if (v.length < 10) return 'Enter valid number';
                      return null;
                    },
                  ),
                  SizedBox(height: 14.h),

                  CustomTextField(
                    controller: controller.addressCtrl,
                    labelText: 'Address (optional)',
                    icon: Icons.location_on_outlined,
                    maxLines: 2,
                  ),
                  SizedBox(height: 14.h),

                  CustomTextField(
                    controller: controller.notesCtrl,
                    labelText: 'Notes / Preferences (optional)',
                    icon: Icons.notes_outlined,
                    maxLines: 3,
                  ),

                  SizedBox(height: 28.h),

                  // ── Measurements ─────────────────────────────────────────────
                  const SectionHeader(title: 'MEASUREMENTS (inches)'),
                  SizedBox(height: 12.h),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: controller.chestCtrl,
                          labelText: 'Chest',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomTextField(
                          controller: controller.waistCtrl,
                          labelText: 'Waist',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: controller.hipCtrl,
                          labelText: 'Hip',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomTextField(
                          controller: controller.lengthCtrl,
                          labelText: 'Length',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: controller.shoulderCtrl,
                          labelText: 'Shoulder',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomTextField(
                          controller: controller.sleeveCtrl,
                          labelText: 'Sleeve',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 36.h),

                  // ── Save button ───────────────────────────────────────────────
                  Obx(() => CustomButton(
                    title: controller.isEditing.value
                        ? 'UPDATE CUSTOMER'
                        : 'SAVE CUSTOMER',
                    loading: controller.loading.value,
                    onPressed: controller.save,
                  )),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}