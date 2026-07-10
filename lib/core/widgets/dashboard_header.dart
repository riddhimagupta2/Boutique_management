import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../config/routing/app_routes.dart';
import '../../config/theme/app_colour.dart';
import '../../module/auth/controller/auth_cont.dart';

class DashboardHeader extends StatelessWidget implements PreferredSizeWidget {
  const DashboardHeader({super.key});

  @override
  Size get preferredSize => Size.fromHeight(40.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      backgroundColor: AppColors.background,

      title: Text(
        "BOUTIQUE HOUSE",
        style: GoogleFonts.montserrat(
          fontSize: 15.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
          color: AppColors.primaryDark,
        ),
      ),
      actions: [
        IconButton(
          splashRadius: 22.r,
          icon: Icon(
            Icons.search_rounded,
            size: 22.sp,
            color: AppColors.textPrimary,
          ),
          onPressed: () {},
        ),

        IconButton(
          splashRadius: 22.r,
          icon: Icon(
            Icons.notifications_none_rounded,
            size: 22.sp,
            color: AppColors.textPrimary,
          ),
          onPressed: () {},
        ),

        Padding(
          padding: EdgeInsets.only(right: 18.w),
          child: InkWell(
            borderRadius: BorderRadius.circular(50.r),
            onTap: () => Get.toNamed(AppRoutes.profile),
            child: CircleAvatar(
              radius: 18.r,
              backgroundColor: AppColors.primary.withOpacity(.15),
              child: Text(
                _initial(),
                style: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _initial() {
    try {
      final email = Get.find<AuthController>().currentUser?.email ?? '';
      return email.isNotEmpty ? email[0].toUpperCase() : "A";
    } catch (_) {
      return "A";
    }
  }
}
