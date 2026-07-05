import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/order_model.dart';
import '../../../core/services/firestore_service.dart';
import '../../../core/utils/app_helpers.dart';
import '../../navigation/widgets/bottom_nav.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final db = FirestoreService.instance;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: StreamBuilder(
          stream: db.orders.orderBy('createdAt', descending: true).snapshots(),
          builder: (_, snap) {
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final orders = snap.data!.docs
                .map((d) => OrderModel.fromDoc(d))
                .toList();

            
            final total = orders.length;
            final delivered =
                orders.where((o) => o.status == 'delivered').length;
            final pending =
                orders.where((o) => o.status != 'delivered').length;
            final overdue = orders.where((o) => o.isOverdue).length;
            final totalRevenue =
            orders.fold<double>(0, (s, o) => s + o.totalAmount);
            final collected =
            orders.fold<double>(0, (s, o) => s + o.advanceAmount);
            final balance = totalRevenue - collected;

            
            final now = DateTime.now();
            final thisMonth = orders
                .where((o) =>
            o.createdAt.year == now.year &&
                o.createdAt.month == now.month)
                .toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Reports',
                      style: GoogleFonts.playfairDisplay(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink)),
                  Text(
                    Helpers.formatMonth(now),
                    style: GoogleFonts.poppins(
                        color: AppColors.stone, fontSize: 13),
                  ),
                  const SizedBox(height: 20),

                  
                  _sectionTitle('REVENUE SUMMARY'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _RevCard('Total Revenue', totalRevenue, AppColors.ink),
                      const SizedBox(width: 10),
                      _RevCard('Collected', collected, AppColors.sage),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _RevCard('Balance Due', balance, AppColors.warning),
                      const SizedBox(width: 10),
                      _RevCard('This Month',
                          thisMonth.fold<double>(
                              0, (s, o) => s + o.totalAmount),
                          AppColors.info),
                    ],
                  ),

                  const SizedBox(height: 20),

                  
                  _sectionTitle('ORDER SUMMARY'),
                  const SizedBox(height: 10),
                  _statsGrid([
                    _StatItem('Total', total.toString(), AppColors.ink),
                    _StatItem('Delivered', delivered.toString(), AppColors.sage),
                    _StatItem('Pending', pending.toString(), AppColors.warning),
                    _StatItem('Overdue', overdue.toString(), AppColors.overdue),
                  ]),

                  const SizedBox(height: 20),

                  
                  _sectionTitle(
                      'THIS MONTH  (${thisMonth.length} orders)'),
                  const SizedBox(height: 10),
                  if (thisMonth.isEmpty)
                    Text('No orders this month',
                        style: GoogleFonts.poppins(color: AppColors.stone))
                  else
                    ...thisMonth.map((o) => _OrderSummaryTile(order: o)),

                  const SizedBox(height: 20),

                  
                  _sectionTitle('PENDING PAYMENTS'),
                  const SizedBox(height: 10),
                  ...orders
                      .where((o) =>
                  o.balanceAmount > 0 && o.status != 'delivered')
                      .take(10)
                      .map((o) => _PendingPaymentTile(order: o)),

                  const SizedBox(height: 80),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(title,
      style: GoogleFonts.montserrat(
          fontSize: 10,
          letterSpacing: 2,
          color: AppColors.stone,
          fontWeight: FontWeight.w600));

  Widget _statsGrid(List<_StatItem> items) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      childAspectRatio: 1,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      children: items.map((item) {
        return Container(
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(item.value,
                  style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: item.color)),
              Text(item.label,
                  style: GoogleFonts.poppins(
                      fontSize: 10, color: item.color),
                  textAlign: TextAlign.center),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _RevCard extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _RevCard(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.dust),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.montserrat(
                    fontSize: 9, color: AppColors.stone, letterSpacing: 1)),
            const SizedBox(height: 6),
            Text(Helpers.rupees(value),
                style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: color)),
          ],
        ),
      ),
    );
  }
}

class _StatItem {
  final String label;
  final String value;
  final Color color;
  _StatItem(this.label, this.value, this.color);
}

class _OrderSummaryTile extends StatelessWidget {
  final OrderModel order;
  const _OrderSummaryTile({required this.order});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed('/order-detail', arguments: order.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.dust),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.orderNumber,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: AppColors.ink)),
                  Text(order.customerName,
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: AppColors.stone)),
                ],
              ),
            ),
            Text(Helpers.rupees(order.totalAmount),
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: AppColors.ink)),
          ],
        ),
      ),
    );
  }
}

class _PendingPaymentTile extends StatelessWidget {
  final OrderModel order;
  const _PendingPaymentTile({required this.order});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed('/order-detail', arguments: order.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.warningLight,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.warning.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.pending_outlined,
                size: 16, color: AppColors.warning),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.customerName,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: AppColors.ink)),
                  Text(order.orderNumber,
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: AppColors.stone)),
                ],
              ),
            ),
            Text('Due: ${Helpers.rupees(order.balanceAmount)}',
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    color: AppColors.warning)),
          ],
        ),
      ),
    );
  }
}