import 'package:flutter/material.dart';

class Breakpoints {
  Breakpoints._();
  static const double mobile  = 600;
  static const double tablet  = 900;
  static const double desktop = 1200;
}

extension ResponsiveContext on BuildContext {
  double get width  => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;

  bool get isMobile  => width < Breakpoints.tablet;
  bool get isTablet  => width >= Breakpoints.tablet && width < Breakpoints.desktop;
  bool get isDesktop => width >= Breakpoints.desktop;

  double get maxContentWidth {
    if (isDesktop) return 1280;
    if (isTablet)  return 900;
    return width;
  }

  int get dashboardGridCount {
    if (isDesktop) return 4;
    if (isTablet)  return 3;
    return 2;
  }
}

class AppResponsive {
  AppResponsive._();

  static double padding(BuildContext ctx) {
    final w = ctx.width;
    if (w >= Breakpoints.desktop) return 40;
    if (w >= Breakpoints.tablet)  return 24;
    return 16;
  }
}

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final w = context.width;
    if (w >= Breakpoints.desktop) return this.desktop ?? tablet ?? mobile;
    if (w >= Breakpoints.tablet)  return tablet ?? mobile;
    return mobile;
  }
}