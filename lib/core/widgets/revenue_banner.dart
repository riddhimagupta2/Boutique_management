import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colour.dart';
import '../../config/theme/app_size.dart';
import '../utils/app_helpers.dart';

class RevenueBanner extends StatelessWidget {
  final double revenue;
  final int customers;
  final double growth;
  final int orders;

  const RevenueBanner({
    super.key,
    required this.revenue,
    required this.customers,
    required this.growth,
    required this.orders,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all((AppSizes.cardGap(context) + 4).r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1410), Color(0xFF2D2015)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusL.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'REVENUE OVERVIEW',
            style: GoogleFonts.montserrat(
              fontSize: 9.sp, color: Colors.white38, letterSpacing: 2,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppHelpers.rupees(revenue),
                      style: GoogleFonts.poppins(
                        fontSize: AppSizes.title(context).sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(Icons.trending_up, color: const Color(0xFF9AAB8E), size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          '+${growth.toStringAsFixed(1)}% this month',
                          style: GoogleFonts.poppins(
                            fontSize: 11.sp, color: const Color(0xFF9AAB8E),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _MiniStat(label: 'CUSTOMERS', value: '$customers', color: AppColors.gold),
                  SizedBox(height: 8.h),
                  _MiniStat(label: 'THIS WEEK', value: '$orders', color: AppColors.info),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(label, style: GoogleFonts.montserrat(fontSize: 8.sp, color: Colors.white38, letterSpacing: 1)),
      SizedBox(height: 2.h),
      Text(value, style: GoogleFonts.poppins(fontSize: 18.sp, fontWeight: FontWeight.bold, color: color)),
    ],
  );
}