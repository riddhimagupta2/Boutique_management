import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colour.dart';
import 'app_size.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle display(BuildContext ctx) => GoogleFonts.playfairDisplay(
    fontSize: AppSizes.title(ctx),
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -.4,
  );

  static TextStyle heading(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.heading(ctx),
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle subHeading(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.body(ctx) + 1,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle body(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.body(ctx),
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyMedium(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.body(ctx),
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static TextStyle bodyBold(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.body(ctx),
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle caption(BuildContext ctx) => GoogleFonts.montserrat(
    fontSize: AppSizes.caption(ctx),
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    letterSpacing: 1.5,
  );

  static TextStyle small(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.caption(ctx),
    color: AppColors.textSecondary,
  );

  static TextStyle label(BuildContext ctx) => GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
    fontSize: AppSizes.caption(ctx),
    color: AppColors.textSecondary,
  );

  static TextStyle number(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.title(ctx) - 4,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle button(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.body(ctx),
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle whiteBody(BuildContext ctx) =>
      GoogleFonts.poppins(fontSize: AppSizes.body(ctx), color: Colors.white);

  static TextStyle whiteHeading(BuildContext ctx) => GoogleFonts.poppins(
    fontSize: AppSizes.heading(ctx),
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );

  static TextStyle whiteCaption(BuildContext ctx) => GoogleFonts.montserrat(
    fontSize: AppSizes.caption(ctx),
    color: Colors.white70,
    letterSpacing: 1.5,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 2,
    color: AppColors.stone,
  );
}
