import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../config/theme/app_colour.dart';
import '../../config/theme/app_size.dart';
import '../../config/theme/app_textstyle.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final String? hint;
  final String? labelText;
  final IconData? icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool isDarkBackground;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.hint,
    this.labelText,
    this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.isDarkBackground = false,
    this.maxLines = 1,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark || isDarkBackground;

    final Color textCol = isDark ? AppColors.white : AppColors.textPrimary;
    final Color hintCol = isDark ? Colors.white38 : AppColors.textHint;
    final Color iconCol = isDark ? Colors.white38 : AppColors.stone;
    final Color fillCol = isDark ? const Color(0xff2A2320) : AppColors.surface;
    final Color borderCol = isDark ? const Color(0xff3A3530) : AppColors.border;
    final Color focusedBorderCol = isDark ? AppColors.primary : AppColors.primaryDark;

    List<TextInputFormatter> formatters = inputFormatters ?? [];
    if (keyboardType == TextInputType.number) {
      if (!formatters.any((f) => f is FilteringTextInputFormatter)) {
        formatters.add(FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')));
      }
    } else if (keyboardType == TextInputType.phone) {
      if (!formatters.any((f) => f is FilteringTextInputFormatter)) {
        formatters.add(FilteringTextInputFormatter.digitsOnly);
      }
    }

    return TextFormField(
      controller: controller,
      initialValue: initialValue,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      inputFormatters: formatters,
      validator: validator,
      scrollPadding: EdgeInsets.only(bottom: 120.h),
      style: AppTextStyles.body(context).copyWith(color: textCol, fontSize: 14.sp),
      decoration: InputDecoration(
        hintText: hint,
        labelText: labelText,
        hintStyle: AppTextStyles.body(context).copyWith(color: hintCol, fontSize: 14.sp),
        labelStyle: AppTextStyles.body(context).copyWith(color: hintCol, fontSize: 14.sp),
        prefixIcon: icon != null ? Icon(icon, color: iconCol, size: 20.sp) : null,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: fillCol,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          borderSide: BorderSide(color: borderCol),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          borderSide: BorderSide(color: focusedBorderCol, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM.r),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        errorStyle: AppTextStyles.small(context).copyWith(color: AppColors.error, fontSize: 11.sp),
      ),
    );
  }
}