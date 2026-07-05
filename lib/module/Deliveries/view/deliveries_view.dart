import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';

import '../../../core/models/order_model.dart';
import '../../../core/utils/app_helpers.dart';
import '../../navigation/widgets/bottom_nav.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../data/repo/order_repo.dart';

class DeliveriesView extends StatelessWidget {
  const DeliveriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,

        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Text('Deliveries',
                    style: GoogleFonts.playfairDisplay(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.ink)),
              ),
              const SizedBox(height: 12),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.dust),
                ),
                child: TabBar(
                  labelStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600, fontSize: 12),
                  unselectedLabelStyle:
                  GoogleFonts.poppins(fontSize: 12),
                  labelColor: AppColors.ink,
                  unselectedLabelColor: AppColors.stone,
                  indicator: BoxDecoration(
                    color: AppColors.goldLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: const [
                    Tab(text: 'Today'),
                    Tab(text: 'Upcoming'),
                    Tab(text: 'Overdue'),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: TabBarView(
                  children: [
                    _DeliveryList(
                      stream: OrderRepository().watchTodayDeliveries(),
                      emptyMsg: 'No deliveries today 🎉',
                      emptyIcon: Icons.celebration_outlined,
                    ),
                    _DeliveryList(
                      stream: OrderRepository().watchUpcomingDeliveries(),
                      emptyMsg: 'No upcoming deliveries this week',
                      emptyIcon: Icons.event_available_outlined,
                    ),
                    _DeliveryList(
                      stream: OrderRepository().watchOverdue(),
                      emptyMsg: 'No overdue orders 🎉',
                      emptyIcon: Icons.check_circle_outline,
                      isOverdue: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeliveryList extends StatelessWidget {
  final Stream<List<OrderModel>> stream;
  final String emptyMsg;
  final IconData emptyIcon;
  final bool isOverdue;

  const _DeliveryList({
    required this.stream,
    required this.emptyMsg,
    required this.emptyIcon,
    this.isOverdue = false,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<OrderModel>>(
      stream: stream,
      builder: (_, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final orders = snap.data ?? [];
        if (orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(emptyIcon, size: 60, color: AppColors.dust),
                const SizedBox(height: 12),
                Text(emptyMsg,
                    style:
                    GoogleFonts.poppins(color: AppColors.stone)),
              ],
            ),
          );
        }
        return ListView.separated(
          padding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          itemCount: orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) => _DeliveryCard(
            order: orders[i],
            isOverdue: isOverdue,
          ),
        );
      },
    );
  }
}

class _DeliveryCard extends StatelessWidget {
  final OrderModel order;
  final bool isOverdue;
  const _DeliveryCard({required this.order, this.isOverdue = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed('/order-detail', arguments: order.id),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isOverdue ? AppColors.overdueLight : AppColors.dust,
            width: isOverdue ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            // Left: date block
            Container(
              width: 50,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isOverdue
                    ? AppColors.overdueLight
                    : AppColors.goldLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    order.deliveryDate.day.toString(),
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: isOverdue
                            ? AppColors.overdue
                            : AppColors.goldDark),
                  ),
                  Text(
                    _monthShort(order.deliveryDate.month),
                    style: GoogleFonts.montserrat(
                        fontSize: 10,
                        color: isOverdue
                            ? AppColors.overdue
                            : AppColors.goldDark),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.orderNumber,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.ink)),
                  const SizedBox(height: 2),
                  Text(order.customerName,
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.stone)),
                  const SizedBox(height: 4),
                  Text(
                    isOverdue
                        ? Helpers.deliveryLabel(order.deliveryDate)
                        : '${order.items.length} item(s)',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: isOverdue
                          ? AppColors.overdue
                          : AppColors.stone,
                      fontWeight: isOverdue
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                StatusChip(status: order.status),
                if (order.balanceAmount > 0) ...[
                  const SizedBox(height: 6),
                  Text(
                    'Bal: ${Helpers.rupees(order.balanceAmount)}',
                    style: GoogleFonts.poppins(
                        fontSize: 10, color: AppColors.warning),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _monthShort(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}