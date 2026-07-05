import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../navigation/widgets/bottom_nav.dart';
import '../../../module/auth/controller/auth_cont.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final user = auth.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Profile',
                  style: GoogleFonts.playfairDisplay(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.ink)),
              const SizedBox(height: 24),

              // ── Avatar & name ──────────────────────────────────────────
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.goldLight,
                      child: Text(
                        (user?.email?.isNotEmpty == true)
                            ? user!.email![0].toUpperCase()
                            : 'A',
                        style: GoogleFonts.poppins(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: AppColors.goldDark),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(user?.email ?? 'Admin',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.goldLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text('Admin',
                          style: GoogleFonts.montserrat(
                              fontSize: 11,
                              color: AppColors.goldDark,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // ── Quick stats ────────────────────────────────────────────
              _sectionLabel('APP INFO'),
              const SizedBox(height: 10),
              _InfoTile(icon: Icons.info_outline,
                  label: 'Version', value: '1.0.0'),
              _InfoTile(icon: Icons.store_outlined,
                  label: 'App', value: 'Boutique House'),
              _InfoTile(icon: Icons.person_outline,
                  label: 'Role', value: 'Admin'),

              const SizedBox(height: 24),

              _sectionLabel('ACCOUNT'),
              const SizedBox(height: 10),

              _ActionTile(
                icon: Icons.lock_outline,
                label: 'Change Password',
                onTap: () {
                  Get.defaultDialog(
                    title: 'Reset Password',
                    content: Text(
                      'A password reset link will be sent to ${user?.email}',
                      style:
                      GoogleFonts.poppins(fontSize: 13, color: AppColors.stone),
                      textAlign: TextAlign.center,
                    ),
                    confirm: ElevatedButton(
                      onPressed: () {
                        auth.resetPassword();
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          foregroundColor: AppColors.ink),
                      child: const Text('Send Link'),
                    ),
                    cancel: TextButton(
                        onPressed: Get.back, child: const Text('Cancel')),
                  );
                },
              ),

              _ActionTile(
                icon: Icons.logout,
                label: 'Logout',
                color: AppColors.overdue,
                onTap: () {
                  Get.defaultDialog(
                    title: 'Logout',
                    content: Text(
                      'Are you sure you want to logout?',
                      style: GoogleFonts.poppins(
                          fontSize: 13, color: AppColors.stone),
                    ),
                    confirm: ElevatedButton(
                      onPressed: auth.logout,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.overdue,
                          foregroundColor: Colors.white),
                      child: const Text('Logout'),
                    ),
                    cancel: TextButton(
                        onPressed: Get.back, child: const Text('Cancel')),
                  );
                },
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) => Text(label,
      style: GoogleFonts.montserrat(
          fontSize: 10,
          letterSpacing: 2,
          color: AppColors.stone,
          fontWeight: FontWeight.w600));
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoTile(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.dust),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.stone),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label,
                style: GoogleFonts.poppins(fontSize: 13, color: AppColors.ink)),
          ),
          Text(value,
              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.stone)),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  const _ActionTile(
      {required this.icon,
        required this.label,
        required this.onTap,
        this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.dust),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color ?? AppColors.ink),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.poppins(
                      fontSize: 13, color: color ?? AppColors.ink)),
            ),
            Icon(Icons.chevron_right,
                size: 18, color: color ?? AppColors.stone),
          ],
        ),
      ),
    );
  }
}