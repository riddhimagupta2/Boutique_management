import 'package:flutter/material.dart';

class Breakpoints {
  static const double mobile  = 600;
  static const double tablet  = 1024;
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= Breakpoints.tablet)  return desktop ?? tablet ?? mobile;
        if (width >= Breakpoints.mobile)  return tablet ?? mobile;
        return mobile;
      },
    );
  }
}

extension ResponsiveContext on BuildContext {
  bool get isMobile  => screenWidth <  Breakpoints.mobile;
  bool get isTablet  => screenWidth <  Breakpoints.tablet;
  bool get isDesktop => screenWidth >= Breakpoints.tablet;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get horizontalPadding => isMobile ? 16 : isTablet ? 24 : 36;
}