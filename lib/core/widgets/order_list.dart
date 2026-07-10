import 'package:flutter/material.dart';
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
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isOverdue
                ? AppColors.overdue.withOpacity(0.3)
                : isToday
                    ? AppColors.gold.withOpacity(0.4)
                    : AppColors.dust,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderNumber,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.gold,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      order.customerName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${order.items.length} items · ${Helpers.rupees(order.balanceAmount)} due',
                      style: const TextStyle(
                        fontSize: 11,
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
                  const SizedBox(height: 6),
                  Text(
                    Helpers.deliveryLabel(order.deliveryDate),
                    style: TextStyle(
                      fontSize: 11,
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
