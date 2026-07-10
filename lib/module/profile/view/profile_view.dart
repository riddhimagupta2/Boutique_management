import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_size.dart';
import '../controller/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Boutique Settings'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        final user = controller.userModel.value;
        if (controller.isLoading.value && user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                        border: Border.all(color: AppColors.primary, width: 2.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 46,
                        backgroundColor: AppColors.primaryLight,
                        child: Text(
                          (user?.ownerName.isNotEmpty == true)
                              ? user!.ownerName[0].toUpperCase()
                              : 'B',
                          style: GoogleFonts.poppins(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      user?.boutiqueName ?? 'Silhouette Boutique',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: context.theme.brightness == Brightness.light
                            ? AppColors.textPrimary
                            : Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Owner: ${user?.ownerName ?? "Management"}',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        user?.email ?? '',
                        style: GoogleFonts.montserrat(
                          fontSize: 11,
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // ── Boutique Details Section ────────────────────────────────────────────
              _sectionLabel('BOUTIQUE DETAILS'),
              const SizedBox(height: 10),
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

              const SizedBox(height: 24),

              // ── Preferences Section ────────────────────────────────────────────
              _sectionLabel('PREFERENCES'),
              const SizedBox(height: 10),
              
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
                      color: context.theme.cardColor,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Select Language',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 15),
                          ListTile(
                            title: const Text('English'),
                            trailing: controller.languageCode.value == 'en'
                                ? const Icon(Icons.check, color: AppColors.primary)
                                : null,
                            onTap: () {
                              controller.changeLanguage('en');
                              Get.back();
                            },
                          ),
                          ListTile(
                            title: const Text('Hindi (हिंदी)'),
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

              const SizedBox(height: 24),

              // ── Security & Maintenance Section ────────────────────────────────────────────
              _sectionLabel('MAINTENANCE & SECURITY'),
              const SizedBox(height: 10),
              _ActionTile(
                icon: Icons.backup_outlined,
                label: 'Backup Data',
                onTap: () => _showConfirmationDialog(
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
                  title: 'Logout',
                  message: 'Are you sure you want to log out of the Boutique management system?',
                  confirmLabel: 'Logout',
                  onConfirm: controller.logout,
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        );
      }),
    );
  }

  Widget _sectionLabel(String label) => Text(
        label,
        style: GoogleFonts.montserrat(
          fontSize: 10,
          letterSpacing: 2,
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      );

  void _showConfirmationDialog({
    required String title,
    required String message,
    required String confirmLabel,
    required VoidCallback onConfirm,
  }) {
    Get.defaultDialog(
      title: title,
      titleStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold),
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          message,
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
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
          minimumSize: const Size(100, 40),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(confirmLabel),
      ),
      cancel: TextButton(
        onPressed: Get.back,
        child: const Text('Cancel'),
      ),
      radius: 12,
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
    final isDark = context.theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: isDark ? Colors.white70 : AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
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
    final isDark = context.theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: isDark ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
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
    final isDark = context.theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.textSecondary),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right, size: 16, color: AppColors.textSecondary),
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
    final isDark = context.theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color ?? (isDark ? Colors.white70 : AppColors.textPrimary)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: color ?? (isDark ? Colors.white70 : AppColors.textPrimary),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.chevron_right, size: 18, color: color ?? AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
