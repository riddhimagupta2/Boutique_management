import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A1410),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 90.w,
              height: 90.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xffC8A24C), width: 1.5.r),
              ),
              child: Icon(
                Icons.content_cut_outlined,
                color: const Color(0xffC8A24C),
                size: 40.sp,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'BOUTIQUE',
              style: GoogleFonts.montserrat(
                color: const Color(0xffC8A24C),
                letterSpacing: 8,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'House',
              style: GoogleFonts.cormorantGaramond(
                color: Colors.white38,
                fontSize: 16.sp,
                letterSpacing: 4,
              ),
            ),
            SizedBox(height: 60.h),
            SizedBox(
              width: 24.w,
              height: 24.h,
              child: const CircularProgressIndicator(
                strokeWidth: 1.5,
                color: Color(0xffC8A24C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}