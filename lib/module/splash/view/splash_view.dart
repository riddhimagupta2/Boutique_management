import 'package:flutter/material.dart';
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
            // Logo placeholder — replace with Image.asset if you have logo
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xffC8A24C), width: 1.5),
              ),
              child: const Icon(
                Icons.diamond_outlined,
                color: Color(0xffC8A24C),
                size: 40,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'BOUTIQUE',
              style: GoogleFonts.montserrat(
                color: const Color(0xffC8A24C),
                letterSpacing: 8,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'House',
              style: GoogleFonts.cormorantGaramond(
                color: Colors.white38,
                fontSize: 16,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 60),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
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