import 'package:flutter/material.dart';
import 'app_responsive.dart';

class AppSizes {
  AppSizes._();

  static const double radiusXS = 6;
  static const double radiusS  = 10;
  static const double radiusM  = 14;
  static const double radiusL  = 18;
  static const double radiusXL = 24;

  static const double iconS  = 16;
  static const double iconM  = 20;
  static const double iconL  = 24;
  static const double iconXL = 32;

  static double screenPadding(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 40;
    if (w >= Breakpoints.tablet)  return 24;
    return 16;
  }

  static double sectionGap(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 40;
    if (w >= Breakpoints.tablet)  return 32;
    return 24;
  }

  static double cardGap(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 20;
    if (w >= Breakpoints.tablet)  return 18;
    return 14;
  }

  static double title(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 38;
    if (w >= Breakpoints.tablet)  return 32;
    return 26;
  }

  static double heading(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 24;
    if (w >= Breakpoints.tablet)  return 22;
    return 18;
  }

  static double body(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 16;
    if (w >= Breakpoints.tablet)  return 15;
    return 13;
  }

  static double caption(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w >= Breakpoints.desktop) return 12;
    if (w >= Breakpoints.tablet)  return 11;
    return 10;
  }

  static double buttonHeight(BuildContext ctx) {
    return MediaQuery.of(ctx).size.width >= Breakpoints.tablet ? 58 : 52;
  }
}