import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../config/theme/app_colour.dart';
import '../utils/app_helpers.dart';
import '../models/order_model.dart';
import 'status_chip.dart';

class OrderListTile extends StatelessWidget {
  final OrderModel order;
  final VoidCallback? onTap;

  const OrderListTile({super.key, required this.order, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isOverdue = order.isOverdue;
    final isToday = _isDueToday(order.deliveryDate);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isOverdue
                ? AppColors.overdue.withOpacity(0.3)
                : isToday
                    ? AppColors.gold.withOpacity(0.4)
                    : AppColors.dust,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(14.r),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderNumber,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.gold,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      order.customerName,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '${order.items.length} items · ${Helpers.rupees(order.balanceAmount)} due',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.stone,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  StatusChip(status: order.status),
                  SizedBox(height: 6.h),
                  Text(
                    Helpers.deliveryLabel(order.deliveryDate),
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      color: isOverdue
                          ? AppColors.overdue
                          : isToday
                              ? AppColors.warning
                              : AppColors.stone,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isDueToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
}
