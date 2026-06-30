import 'package:flutter/material.dart';
import 'app_colour.dart';


class AppTextStyles {
  // Display (headings)
  static const TextStyle display1 = TextStyle(
    fontSize: 34, fontWeight: FontWeight.w300,
    color: AppColors.ink, letterSpacing: -.5, height: 1.15,
  );
  static const TextStyle display2 = TextStyle(
    fontSize: 28, fontWeight: FontWeight.w300,
    color: AppColors.ink, letterSpacing: -.3,
  );
  static const TextStyle display3 = TextStyle(
    fontSize: 22, fontWeight: FontWeight.w400,
    color: AppColors.ink,
  );

  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 15, fontWeight: FontWeight.w400,
    color: AppColors.ink, height: 1.5,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w400,
    color: AppColors.ink, height: 1.5,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 11, fontWeight: FontWeight.w400,
    color: AppColors.stone,
  );

  // Label
  static const TextStyle labelLarge = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w600,
    color: AppColors.ink, letterSpacing: .3,
  );
  static const TextStyle labelMedium = TextStyle(
    fontSize: 11, fontWeight: FontWeight.w500,
    color: AppColors.ink, letterSpacing: .3,
  );
  static const TextStyle labelSmall = TextStyle(
    fontSize: 10, fontWeight: FontWeight.w500,
    color: AppColors.stone,
    letterSpacing: 1.5, height: 1.4,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 9, fontWeight: FontWeight.w500,
    color: AppColors.stone, letterSpacing: 2,
  );

  // Gold accent
  static const TextStyle goldLabel = TextStyle(
    fontSize: 11, fontWeight: FontWeight.w600,
    color: AppColors.gold, letterSpacing: 1,
  );

  // Dark theme (login/register screens)
  static const TextStyle darkDisplay = TextStyle(
    fontSize: 32, fontWeight: FontWeight.w300,
    color: Colors.white, height: 1.2,
  );
  static const TextStyle darkBody = TextStyle(
    fontSize: 13, color: Colors.white60,
  );
  static const TextStyle darkLabel = TextStyle(
    fontSize: 10, fontWeight: FontWeight.w500,
    color: Colors.white38, letterSpacing: 2,
  );
}