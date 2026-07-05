import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colour.dart';
import '../../config/routing/app_routes.dart';
import '../../module/auth/controller/auth_cont.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BOUTIQUE HOUSE',
              style: GoogleFonts.montserrat(
                fontSize: 10, letterSpacing: 3,
                fontWeight: FontWeight.w600, color: AppColors.primaryDark,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 22),
          onPressed: () {},
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.profile),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.goldLight,
            child: Text(
              _initial(),
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.goldDark, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  String _initial() {
    try {
      final email = Get.find<AuthController>().currentUser?.email ?? '';
      return email.isNotEmpty ? email[0].toUpperCase() : 'A';
    } catch (_) {
      return 'A';
    }
  }
}