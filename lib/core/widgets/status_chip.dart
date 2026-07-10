import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colour.dart';

const List<String> kOrderStatuses = [
  'received', 'measurementTaken', 'cutting', 'stitching',
  'embroidery', 'trial', 'readyForDelivery', 'delivered',
];

const Map<String, String> kStatusLabels = {
  'received':         'Received',
  'measurementTaken': 'Measurement',
  'cutting':          'Cutting',
  'stitching':        'Stitching',
  'embroidery':       'Embroidery',
  'trial':            'Trial',
  'readyForDelivery': 'Ready',
  'delivered':        'Delivered',
};

class StatusChip extends StatelessWidget {
  final String status;
  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final bg    = AppColors.statusChipBg[status] ?? const Color(0xFFEEEEEE);
    final fg    = AppColors.statusChipFg[status] ?? AppColors.stone;
    final label = kStatusLabels[status] ?? _cap(status);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 10.sp, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }

  String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}