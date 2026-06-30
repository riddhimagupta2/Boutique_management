import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xffF8F4EE);
  static const Color progress = Color(0xff2D83C5);
  static const Color success = Color(0xff2E7050);
  static const Color black = Color(0xff1B1B1B);
  static const Color border = Color(0xffDDD7D0);
  static const Color grey = Color(0xff7A7A7A);

  static const Color ink = Color(0xFF1A1410);
  static const Color inkLight = Color(0xFF2D2520);
  static const Color cream = Color(0xFFFAF8F4);
  static const Color parch = Color(0xFFF5F0E8);
  static const Color white = Color(0xFFFFFFFF);

  // Gold accent
  static const Color gold = Color(0xFFE8B84B);
  static const Color goldLight = Color(0xFFE8D5B0);
  static const Color goldDark = Color(0xFFC9A030);

  // Neutrals
  static const Color stone = Color(0xFF8B7D6B);
  static const Color dust = Color(0xFFD4CDC4);
  static const Color blush = Color(0xFFE8D5CE);

  // Status colors
  static const Color sage = Color(0xFF9AAB8E); // done / success
  static const Color sageLight = Color(0xFFEEF3EC);
  static const Color warning = Color(0xFFC07A52); // today / pending
  static const Color warningLight = Color(0xFFFFF3EB);
  static const Color overdue = Color(0xFFC05252); // overdue / error
  static const Color overdueLight = Color(0xFFFFEBEB);
  static const Color info = Color(0xFF4A7AAA); // in progress
  static const Color infoLight = Color(0xFFEBF2FF);

  // Dark theme (login/register)
  static const Color darkSurface = Color(0xFF13161E);
  static const Color darkSurface2 = Color(0xFF191D27);
  static const Color darkBorder = Color(0xFF2E3445);

  // Chip colors for each WorkType / status
  static const Map<String, Color> statusChipBg = {
    'received': Color(0xFFEEEDF8),
    'measurementTaken': Color(0xFFF3EEEC),
    'cutting': Color(0xFFF3EEEC),
    'stitching': Color(0xFFEEF3EC),
    'embroidery': Color(0xFFEEEDF8),
    'trial': Color(0xFFF5EEF5),
    'readyForDelivery': Color(0xFFF0EBE2),
    'delivered': Color(0xFFF0F0F0),
  };

  static const Map<String, Color> statusChipFg = {
    'received': Color(0xFF4A4A7A),
    'measurementTaken': Color(0xFF7A5A44),
    'cutting': Color(0xFF7A4A44),
    'stitching': Color(0xFF4A7A44),
    'embroidery': Color(0xFF4A4A7A),
    'trial': Color(0xFF7A4A7A),
    'readyForDelivery': Color(0xFF7A6044),
    'delivered': Color(0xFF888888),
  };
}
