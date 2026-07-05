import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFE3B448);
  static const Color primaryDark = Color(0xFFC79A2B);
  static const Color primaryLight = Color(0xFFF7E8BE);

  static const Color background = Color(0xFFFAF8F4);
  static const Color surface = Colors.white;
  static const Color card = Colors.white;
  static const Color parch = Color(0xFFF5F0E8);
  static const Color cream = Color(0xFFFAF8F4);

  static const Color textPrimary = Color(0xFF1A1410);
  static const Color textSecondary = Color(0xFF7A7269);
  static const Color textHint = Color(0xFFA9A29B);

  static const Color border = Color(0xFFE6DED3);
  static const Color divider = Color(0xFFF0ECE6);
  static const Color dust = Color(0xFFD4CDC4);

  static const Color white = Colors.white;
  static const Color ink = Color(0xFF1A1410);
  static const Color inkLight = Color(0xFF2D2520);
  static const Color stone = Color(0xFF8B7D6B);
  static const Color blush = Color(0xFFE8D5CE);

  static const Color gold = Color(0xFFE8B84B);
  static const Color goldLight = Color(0xFFE8D5B0);
  static const Color goldDark = Color(0xFFC9A030);

  static const Color success = Color(0xFF4D8B5B);
  static const Color successLight = Color(0xFFEAF6EE);
  static const Color sage = Color(0xFF9AAB8E);
  static const Color sageLight = Color(0xFFEEF3EC);

  static const Color warning = Color(0xFFC78944);
  static const Color warningLight = Color(0xFFFFF4E8);

  static const Color error = Color(0xFFC85757);
  static const Color errorLight = Color(0xFFFFECEC);
  static const Color overdue = Color(0xFFC05252);
  static const Color overdueLight = Color(0xFFFFEBEB);

  static const Color info = Color(0xFF467AB7);
  static const Color infoLight = Color(0xFFEAF3FF);

  static const Color progress = Color(0xFF2D83C5);

  static const Color darkBackground = Color(0xFF15171C);
  static const Color darkSurface = Color(0xFF1D2128);
  static const Color darkSurface2 = Color(0xFF191D27);
  static const Color darkBorder = Color(0xFF313744);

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
