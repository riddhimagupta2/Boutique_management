import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_size.dart';
import '../../../config/theme/app_textstyle.dart';
import '../controller/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Boutique Settings', style: AppTextStyles.display(context).copyWith(fontSize: 20.sp)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        final user = controller.userModel.value;
        if (controller.isLoading.value && user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Header Profile Details ──────────────────────────────────────────
                  Center(
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primary, width: 2.5.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                spreadRadius: 2,
                              )
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 46.r,
                            backgroundColor: AppColors.primaryLight,
                            child: Text(
                              (user?.ownerName.isNotEmpty == true)
                                  ? user!.ownerName[0].toUpperCase()
                                  : 'B',
                              style: AppTextStyles.heading(context).copyWith(
                                fontSize: 36.sp,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 14.h),
                        Text(
                          user?.boutiqueName ?? 'Silhouette Boutique',
                          style: AppTextStyles.display(context).copyWith(
                            fontSize: 22.sp,
                            color: isDark ? AppColors.white : AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Owner: ${user?.ownerName ?? "Management"}',
                          style: AppTextStyles.bodyMedium(context).copyWith(
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            user?.email ?? '',
                            style: AppTextStyles.caption(context).copyWith(
                              fontSize: 11.sp,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // ── Boutique Details Section ────────────────────────────────────────────
                  _sectionLabel(context, 'BOUTIQUE DETAILS'),
                  SizedBox(height: 10.h),
                  _DetailTile(
                    icon: Icons.phone_outlined,
                    label: 'Phone',
                    value: user?.phone ?? 'Not Provided',
                  ),
                  _DetailTile(
                    icon: Icons.location_city_outlined,
                    label: 'City',
                    value: user?.city ?? 'Not Provided',
                  ),
                  _DetailTile(
                    icon: Icons.map_outlined,
                    label: 'Address',
                    value: user?.address ?? 'Not Provided',
                  ),
                  if (user?.gst != null && user!.gst!.isNotEmpty)
                    _DetailTile(
                      icon: Icons.receipt_long_outlined,
                      label: 'GST Number',
                      value: user.gst!,
                    ),

                  SizedBox(height: 24.h),

                  // ── Preferences Section ────────────────────────────────────────────
                  _sectionLabel(context, 'PREFERENCES'),
                  SizedBox(height: 10.h),
                  
                  // Dark Mode Toggler
                  _PreferenceSwitchTile(
                    icon: Icons.dark_mode_outlined,
                    label: 'Dark Mode',
                    value: controller.isDarkMode.value,
                    onChanged: controller.toggleTheme,
                  ),
                  
                  // Language Switcher
                  _PreferenceSelectTile(
                    icon: Icons.language_outlined,
                    label: 'Language',
                    value: controller.languageCode.value == 'en' ? 'English' : 'Hindi (हिंदी)',
                    onTap: () {
                      Get.bottomSheet(
                        Container(
                          color: isDark ? AppColors.darkSurface : AppColors.white,
                          padding: EdgeInsets.all(20.r),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Select Language',
                                style: AppTextStyles.heading(context).copyWith(
                                  fontSize: 16.sp,
                                ),
                              ),
                              SizedBox(height: 15.h),
                              ListTile(
                                title: Text('English', style: AppTextStyles.body(context)),
                                trailing: controller.languageCode.value == 'en'
                                    ? const Icon(Icons.check, color: AppColors.primary)
                                    : null,
                                onTap: () {
                                  controller.changeLanguage('en');
                                  Get.back();
                                },
                              ),
                              ListTile(
                                title: Text('Hindi (हिंदी)', style: AppTextStyles.body(context)),
                                trailing: controller.languageCode.value == 'hi'
                                    ? const Icon(Icons.check, color: AppColors.primary)
                                    : null,
                                onTap: () {
                                  controller.changeLanguage('hi');
                                  Get.back();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 24.h),

                  // ── Security & Maintenance Section ────────────────────────────────────────────
                  _sectionLabel(context, 'MAINTENANCE & SECURITY'),
                  SizedBox(height: 10.h),
                  _ActionTile(
                    icon: Icons.backup_outlined,
                    label: 'Backup Data',
                    onTap: () => _showConfirmationDialog(
                      context: context,
                      title: 'Backup Data',
                      message: 'This will perform a full backup of your customers, orders, and payments to cloud storage.',
                      confirmLabel: 'Backup Now',
                      onConfirm: controller.backupData,
                    ),
                  ),
                  _ActionTile(
                    icon: Icons.settings_backup_restore_outlined,
                    label: 'Restore Data',
                    onTap: () => _showConfirmationDialog(
                      context: context,
                      title: 'Restore Data',
                      message: 'This will restore your data to the last saved backup. Current un-synchronized local changes might be lost.',
                      confirmLabel: 'Restore Now',
                      onConfirm: controller.restoreData,
                    ),
                  ),
                  _ActionTile(
                    icon: Icons.lock_outline,
                    label: 'Change Password',
                    onTap: () => _showConfirmationDialog(
                      context: context,
                      title: 'Reset Password',
                      message: 'A password reset link will be sent to your registered email address:\n${user?.email}',
                      confirmLabel: 'Send Link',
                      onConfirm: controller.changePassword,
                    ),
                  ),
                  _ActionTile(
                    icon: Icons.logout,
                    label: 'Logout',
                    color: AppColors.error,
                    onTap: () => _showConfirmationDialog(
                      context: context,
                      title: 'Logout',
                      message: 'Are you sure you want to log out of the Boutique management system?',
                      confirmLabel: 'Logout',
                      onConfirm: controller.logout,
                    ),
                  ),

                  SizedBox(height: 80.h),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _sectionLabel(BuildContext context, String label) => Text(
        label,
        style: AppTextStyles.caption(context).copyWith(
          fontSize: 10.sp,
          color: AppColors.textSecondary,
        ),
      );

  void _showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String message,
    required String confirmLabel,
    required VoidCallback onConfirm,
  }) {
    Get.defaultDialog(
      title: title,
      titleStyle: AppTextStyles.heading(context).copyWith(fontSize: 16.sp),
      content: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Text(
          message,
          style: AppTextStyles.body(context).copyWith(fontSize: 13.sp, color: AppColors.textSecondary),
          textAlign: TextAlign.center,
        ),
      ),
      confirm: ElevatedButton(
        onPressed: () {
          Get.back();
          onConfirm();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: title == 'Logout' ? AppColors.error : AppColors.primary,
          foregroundColor: title == 'Logout' ? Colors.white : AppColors.textPrimary,
          minimumSize: Size(100.w, 40.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
        ),
        child: Text(confirmLabel),
      ),
      cancel: TextButton(
        onPressed: Get.back,
        child: Text('Cancel', style: AppTextStyles.body(context)),
      ),
      radius: AppSizes.radiusM.r,
    );
  }
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: AppColors.textSecondary),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium(context).copyWith(
                fontSize: 13.sp,
                color: isDark ? Colors.white70 : AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            value,
            style: AppTextStyles.body(context).copyWith(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _PreferenceSwitchTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  
  const _PreferenceSwitchTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: AppColors.textSecondary),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium(context).copyWith(
                fontSize: 13.sp,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _PreferenceSelectTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  
  const _PreferenceSelectTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18.sp, color: AppColors.textSecondary),
            SizedBox(width: 14.w),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  fontSize: 13.sp,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
            Text(
              value,
              style: AppTextStyles.bodyMedium(context).copyWith(
                fontSize: 13.sp,
                color: AppColors.primaryDark,
              ),
            ),
            SizedBox(width: 4.w),
            Icon(Icons.chevron_right, size: 16.sp, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18.sp, color: color ?? (isDark ? Colors.white70 : AppColors.textPrimary)),
            SizedBox(width: 14.w),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  fontSize: 13.sp,
                  color: color ?? (isDark ? Colors.white70 : AppColors.textPrimary),
                ),
              ),
            ),
            Icon(Icons.chevron_right, size: 18.sp, color: color ?? AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
