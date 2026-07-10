import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../config/theme/app_colour.dart';

typedef Helpers = AppHelpers;

class AppHelpers {
  AppHelpers._();

  static final DateFormat _fullDate = DateFormat('dd MMM yyyy');
  static final DateFormat _shortDate = DateFormat('dd MMM');
  static final DateFormat _monthYear = DateFormat('MMMM yyyy');
  static final DateFormat _time = DateFormat('hh:mm a');
  static final DateFormat _dayMonth = DateFormat('EEE, dd MMM');

  static String formatDate(DateTime d) => _fullDate.format(d);
  static String formatShortDate(DateTime d) => _shortDate.format(d);
  static String formatMonth(DateTime d) => _monthYear.format(d);
  static String formatTime(DateTime d) => _time.format(d);
  static String formatShort(DateTime d) => _shortDate.format(d);
  static String today() => _dayMonth.format(DateTime.now());

  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );
  static String formatCurrency(num amount) => _currency.format(amount);
  static String rupees(double amount) => _currency.format(amount.toInt());

  static String formatCompactCurrency(num amount) {
    if (amount >= 10000000) {
      return '₹${(amount / 10000000).toStringAsFixed(1)}Cr';
    }
    if (amount >= 100000) {
      return '₹${(amount / 100000).toStringAsFixed(1)}L';
    }
    if (amount >= 1000) {
      return '₹${(amount / 1000).toStringAsFixed(1)}k';
    }
    return '₹${amount.toStringAsFixed(0)}';
  }

  static String greeting() {
    final h = DateTime.now().hour;
    if (h >= 5 && h < 12) return 'Good Morning';
    if (h >= 12 && h < 17) return 'Good Afternoon';
    if (h >= 17 && h < 21) return 'Good Evening';
    return 'Good Night';
  }

  static String greetingMessage() {
    final h = DateTime.now().hour;
    if (h >= 5 && h < 12) return "Let's make today productive.";
    if (h >= 12 && h < 17) return 'Hope your day is going well.';
    if (h >= 17 && h < 21) return "Let's wrap up today's work.";
    return 'Take some rest and recharge.';
  }

  static String deliveryLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';
    if (diff < 0) return '${diff.abs()} days overdue';
    if (diff <= 7) return 'In $diff days';
    return formatShortDate(date);
  }

  static Color deliveryColor(DateTime date, bool delivered) {
    if (delivered) return Colors.grey;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;
    if (diff < 0) return AppColors.error;
    if (diff == 0) return AppColors.warning;
    if (diff <= 3) return AppColors.info;
    return AppColors.success;
  }

  static Color statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'received':
        return AppColors.info;
      case 'measurement':
        return const Color(0xFF7B68EE);
      case 'cutting':
        return Colors.orange;
      case 'stitching':
        return AppColors.success;
      case 'embroidery':
        return Colors.indigo;
      case 'trial':
        return Colors.deepPurple;
      case 'ready':
        return AppColors.warning;
      case 'delivered':
        return Colors.grey;
      default:
        return AppColors.textSecondary;
    }
  }

  static Color statusBackground(String status) {
    switch (status.toLowerCase()) {
      case 'received':
        return AppColors.infoLight;
      case 'measurement':
        return const Color(0xFFF4EEFF);
      case 'cutting':
        return const Color(0xFFFFF2E5);
      case 'stitching':
        return AppColors.successLight;
      case 'embroidery':
        return const Color(0xFFEEF2FF);
      case 'trial':
        return const Color(0xFFF7EEFF);
      case 'ready':
        return AppColors.warningLight;
      case 'delivered':
        return const Color(0xFFF0F0F0);
      default:
        return const Color(0xFFF5F5F5);
    }
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static double screenWidth(BuildContext ctx) => MediaQuery.of(ctx).size.width;
  static double screenHeight(BuildContext ctx) =>
      MediaQuery.of(ctx).size.height;
  static bool keyboardVisible(BuildContext ctx) =>
      MediaQuery.of(ctx).viewInsets.bottom > 0;

  static const SizedBox h4 = SizedBox(height: 4);
  static const SizedBox h8 = SizedBox(height: 8);
  static const SizedBox h12 = SizedBox(height: 12);
  static const SizedBox h16 = SizedBox(height: 16);
  static const SizedBox h20 = SizedBox(height: 20);
  static const SizedBox h24 = SizedBox(height: 24);
  static const SizedBox h32 = SizedBox(height: 32);
  static const SizedBox h40 = SizedBox(height: 40);

  static const SizedBox w4 = SizedBox(width: 4);
  static const SizedBox w8 = SizedBox(width: 8);
  static const SizedBox w12 = SizedBox(width: 12);
  static const SizedBox w16 = SizedBox(width: 16);
  static const SizedBox w20 = SizedBox(width: 20);
  static const SizedBox w24 = SizedBox(width: 24);
}
