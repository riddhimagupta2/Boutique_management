import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colour.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: GoogleFonts.montserrat(
      fontSize: 10.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 2,
      color: AppColors.stone,
    ),
  );
}