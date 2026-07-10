import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../config/theme/app_colour.dart';
import '../../config/theme/app_size.dart';
import '../../config/theme/app_textstyle.dart';

enum ButtonType { primary, secondary, outline }

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final bool loading;
  final ButtonType type;

  const CustomButton({
    super.key,
    required this.title,
    this.onPressed,
    this.loading = false,
  }) : type = ButtonType.primary;

  const CustomButton.secondary({
    super.key,
    required this.title,
    this.onPressed,
    this.loading = false,
  }) : type = ButtonType.secondary;

  const CustomButton.outline({
    super.key,
    required this.title,
    this.onPressed,
    this.loading = false,
  }) : type = ButtonType.outline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Color buttonColor;
    Color textColor;
    BorderSide? border;

    switch (type) {
      case ButtonType.secondary:
        buttonColor = isDark ? AppColors.darkSurface : AppColors.parch;
        textColor = isDark ? AppColors.white : AppColors.textPrimary;
        border = BorderSide(color: isDark ? AppColors.darkBorder : AppColors.border);
        break;
      case ButtonType.outline:
        buttonColor = Colors.transparent;
        textColor = isDark ? AppColors.primary : AppColors.primaryDark;
        border = BorderSide(color: isDark ? AppColors.primary : AppColors.primaryDark, width: 1.5);
        break;
      case ButtonType.primary:
        buttonColor = AppColors.primary;
        textColor = AppColors.textPrimary;
        border = null;
        break;
    }

    final VoidCallback? activeOnPressed = (loading || onPressed == null) ? null : onPressed;

    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight(context).h,
      child: ElevatedButton(
        onPressed: activeOnPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: textColor,
          disabledBackgroundColor: buttonColor.withOpacity(0.4),
          disabledForegroundColor: textColor.withOpacity(0.4),
          elevation: 0,
          side: border,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          ),
        ),
        child: loading
            ? SizedBox(
                width: 20.w,
                height: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2.r,
                  color: textColor,
                ),
              )
            : Text(
                title.toUpperCase(),
                style: AppTextStyles.button(context).copyWith(
                  color: textColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
      ),
    );
  }
}