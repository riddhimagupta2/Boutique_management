import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../../config/theme/app_colour.dart';


class Helpers {
  static final _date   = DateFormat('dd MMM yyyy');
  static final _short  = DateFormat('dd MMM');
  static final _month  = DateFormat('MMMM yyyy');
  static final _rupee  = NumberFormat('##,##,###');

  static String formatDate(DateTime d)  => _date.format(d);
  static String formatShort(DateTime d) => _short.format(d);
  static String formatMonth(DateTime d) => _month.format(d);
  static String rupees(double amt)      => 'Rs. ${_rupee.format(amt.toInt())}';

  static String deliveryLabel(DateTime d) {
    final now  = DateTime.now();
    final diff = d.difference(DateTime(now.year, now.month, now.day)).inDays;
    if (diff == 0)  return 'Aaj';
    if (diff == 1)  return 'Kal';
    if (diff == -1) return 'Kal tha';
    if (diff < 0)   return '${diff.abs()} din late';
    if (diff <= 7)  return '$diff din mein';
    return formatShort(d);
  }

  static Color deliveryColor(DateTime d, bool delivered) {
    if (delivered) return AppColors.stone;
    final now  = DateTime.now();
    final diff = d.difference(DateTime(now.year, now.month, now.day)).inDays;
    if (diff < 0)  return AppColors.overdue;
    if (diff == 0) return AppColors.warning;
    return AppColors.ink;
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}