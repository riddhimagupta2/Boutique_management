import 'package:intl/intl.dart';

abstract class Helpers {
  static final _dateFmt   = DateFormat('dd MMM yyyy');
  static final _shortFmt  = DateFormat('dd MMM');
  static final _monthFmt  = DateFormat('MMMM yyyy');
  static final _rupeeFmt  = NumberFormat('##,##,###');

  static String formatDate(DateTime d)      => _dateFmt.format(d);
  static String formatShort(DateTime d)     => _shortFmt.format(d);
  static String formatMonth(DateTime d)     => _monthFmt.format(d);
  static String rupees(double amt)          => 'Rs. ${_rupeeFmt.format(amt.toInt())}';

  static String deliveryLabel(DateTime d) {
    final now  = DateTime.now();
    final diff = d.difference(DateTime(now.year, now.month, now.day)).inDays;
    if (diff == 0)  return 'Today';
    if (diff == 1)  return 'Tomorrow';
    if (diff <  0)  return '${diff.abs()} days late';
    return formatShort(d);
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}