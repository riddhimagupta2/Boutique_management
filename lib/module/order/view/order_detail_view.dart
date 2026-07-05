import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/order_item.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/app_helpers.dart';
import 'package:collection/collection.dart';
import '../../../core/widgets/status_chip.dart' hide kOrderStatuses, kStatusLabels;
import '../../../data/repo/order_repo.dart';
import '../controller/order_cont.dart';

class OrderDetailView extends StatelessWidget {
  const OrderDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderId = Get.arguments as String;
    final repo = OrderRepository();
    final ctrl = Get.find<OrderController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Order Detail',
            style: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.bold, color: AppColors.ink)),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
        actions: [
          StreamBuilder<OrderModel?>(
            stream: repo.watchAll().map(
                    (list) => _ListExt(list).firstWhereOrNull((o) => o.id == orderId)),
            builder: (_, snap) {
              final order = snap.data;
              if (order == null) return const SizedBox.shrink();
              return PopupMenuButton<String>(
                onSelected: (v) {
                  if (v == 'edit') ctrl.startEdit(order);
                  if (v == 'delete') ctrl.delete(order.id);
                  if (v == 'pay') ctrl.addPayment(order);
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit Order')),
                  const PopupMenuItem(
                      value: 'pay', child: Text('Add Payment')),
                  const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete',
                          style: TextStyle(color: Colors.red))),
                ],
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<List<OrderModel>>(
        stream: repo.watchAll(),
        builder: (_, snap) {
          final order =
          snap.data?.firstWhere((o) => o.id == orderId);
          if (order == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Order Header ─────────────────────────────────────────
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(order.orderNumber,
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    color: AppColors.ink)),
                          ),
                          StatusChip(status: order.status),
                          if (order.priority == 'urgent') ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.overdueLight,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text('URGENT',
                                  style: GoogleFonts.montserrat(
                                      fontSize: 9,
                                      color: AppColors.overdue,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      _infoRow(Icons.person_outline, order.customerName),
                      const SizedBox(height: 6),
                      _infoRow(Icons.phone_outlined, order.customerMobile),
                      const SizedBox(height: 6),
                      _infoRow(Icons.calendar_today_outlined,
                          'Booked: ${Helpers.formatDate(order.bookingDate)}'),
                      const SizedBox(height: 6),
                      _infoRow(
                        Icons.local_shipping_outlined,
                        'Delivery: ${Helpers.formatDate(order.deliveryDate)}',
                        color: order.isOverdue
                            ? AppColors.overdue
                            : AppColors.ink,
                      ),
                      if (order.remarks.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        _infoRow(Icons.notes_outlined, order.remarks),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── Status Pipeline ──────────────────────────────────────
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('WORKFLOW',
                          style: GoogleFonts.montserrat(
                              fontSize: 10,
                              letterSpacing: 2,
                              color: AppColors.stone)),
                      const SizedBox(height: 14),
                      _StatusPipeline(currentStatus: order.status),
                      const SizedBox(height: 16),
                      // Quick update buttons
                      _NextStatusButton(order: order),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── Items ────────────────────────────────────────────────
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ITEMS (${order.items.length})',
                          style: GoogleFonts.montserrat(
                              fontSize: 10,
                              letterSpacing: 2,
                              color: AppColors.stone)),
                      const SizedBox(height: 12),
                      ...order.items.map((item) => _ItemRow(item: item)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── Payment ──────────────────────────────────────────────
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('PAYMENT',
                          style: GoogleFonts.montserrat(
                              fontSize: 10,
                              letterSpacing: 2,
                              color: AppColors.stone)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _paymentTile('Total',
                              Helpers.rupees(order.totalAmount),
                              AppColors.ink),
                          _paymentTile('Advance',
                              Helpers.rupees(order.advanceAmount),
                              AppColors.sage),
                          _paymentTile('Balance',
                              Helpers.rupees(order.balanceAmount),
                              order.balanceAmount > 0
                                  ? AppColors.warning
                                  : AppColors.sage),
                        ],
                      ),
                      const SizedBox(height: 12),
                      StreamBuilder(
                        stream: ctrl.paymentsForOrder(order.id),
                        builder: (_, snap) {
                          if (!snap.hasData || snap.data!.isEmpty) {
                            return Text('No payments recorded',
                                style: GoogleFonts.poppins(
                                    color: AppColors.stone, fontSize: 12));
                          }
                          return Column(
                            children: snap.data!.map((p) {
                              return Padding(
                                padding:
                                const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  children: [
                                    const Icon(Icons.check_circle_outline,
                                        size: 14, color: AppColors.sage),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${Helpers.rupees(p.amount)}  ·  ${p.method.toUpperCase()}  ·  ${Helpers.formatDate(p.date)}',
                                      style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          color: AppColors.stone),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      if (order.balanceAmount > 0)
                        OutlinedButton.icon(
                          onPressed: () => ctrl.addPayment(order),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Add Payment'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.goldDark,
                            side: const BorderSide(color: AppColors.gold),
                            minimumSize: const Size(double.infinity, 44),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 80),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.dust),
      ),
      child: child,
    );
  }

  Widget _infoRow(IconData icon, String text, {Color? color}) {
    return Row(
      children: [
        Icon(icon, size: 15, color: color ?? AppColors.stone),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: color ?? AppColors.ink)),
        ),
      ],
    );
  }

  Widget _paymentTile(String label, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(label,
              style: GoogleFonts.montserrat(
                  fontSize: 9, color: AppColors.stone, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: color)),
        ],
      ),
    );
  }
}

class _StatusPipeline extends StatelessWidget {
  final String currentStatus;
  const _StatusPipeline({required this.currentStatus});

  @override
  Widget build(BuildContext context) {
    final currentIdx = kOrderStatuses.indexOf(currentStatus);
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: kOrderStatuses.length,
        itemBuilder: (_, i) {
          final s = kOrderStatuses[i];
          final isDone = i <= currentIdx;
          final isCurrent = i == currentIdx;
          return Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDone ? AppColors.gold : AppColors.dust,
                      border: isCurrent
                          ? Border.all(color: AppColors.goldDark, width: 2)
                          : null,
                    ),
                    child: Icon(
                      isDone ? Icons.check : Icons.circle_outlined,
                      size: 14,
                      color: isDone ? AppColors.ink : AppColors.stone,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: 60,
                    child: Text(
                      kStatusLabels[s] ?? s,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 8,
                        color: isDone ? AppColors.ink : AppColors.stone,
                        fontWeight: isCurrent
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
              if (i < kOrderStatuses.length - 1)
                Container(
                  width: 16,
                  height: 2,
                  color: i < currentIdx ? AppColors.gold : AppColors.dust,
                ),
            ],
          );
        },
      ),
    );
  }
}

class _NextStatusButton extends StatelessWidget {
  final OrderModel order;
  const _NextStatusButton({required this.order});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OrderController>();
    final currentIdx = kOrderStatuses.indexOf(order.status);
    if (currentIdx >= kOrderStatuses.length - 1) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: AppColors.sage, size: 18),
            const SizedBox(width: 8),
            Text('Order Delivered',
                style: GoogleFonts.poppins(
                    color: AppColors.sage, fontWeight: FontWeight.w600)),
          ],
        ),
      );
    }
    final nextStatus = kOrderStatuses[currentIdx + 1];
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => ctrl.updateStatus(order.id, nextStatus),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.ink,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Text(
              'Mark as ${kStatusLabels[nextStatus]}',
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w700, fontSize: 12),
            ),
          ),
        ),
        if (currentIdx > 0) ...[
          const SizedBox(width: 10),
          OutlinedButton(
            onPressed: () => ctrl.updateStatus(
                order.id, kOrderStatuses[currentIdx - 1]),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.dust),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            ),
            child: const Icon(Icons.undo, size: 18, color: AppColors.stone),
          ),
        ],
      ],
    );
  }
}

class _ItemRow extends StatelessWidget {
  final OrderItemModel item;
  const _ItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.fiber_manual_record,
              size: 8, color: AppColors.gold),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '${item.itemName}  ·  ${item.workType}',
              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.ink),
            ),
          ),
          if (item.price > 0)
            Text(Helpers.rupees(item.price),
                style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.stone,
                    fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

extension _ListExt<T> on List<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    for (final e in this) {
      if (test(e)) return e;
    }
    return null;
  }
}