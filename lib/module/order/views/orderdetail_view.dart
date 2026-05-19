import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/utils/app_colours.dart';
import '../../../config/utils/app_helpers.dart';
import '../../../core/services/qr_service.dart';
import '../../../core/widgets/custom_chip.dart';
import '../../../core/widgets/wrokflow.dart';
import '../../../data/controller/order_cont.dart';
import '../../../data/models/order_model.dart';

class OrderDetailView extends GetView<OrderController> {
  const OrderDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderModel order = Get.arguments;
    final qr = Get.find<QrService>();

    return Scaffold(
      appBar: AppBar(
        title: Text(order.orderNumber),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code),
            tooltip: 'Share QR',
            onPressed: () => qr.showQrSheet(context, order),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderCard(order: order),
            const SizedBox(height: 16),

            _SectionTitle('Update Status'),
            _StatusSelector(order: order, controller: controller),
            const SizedBox(height: 16),

            _SectionTitle('Progress'),
            Workflow(currentStatus: order.status),
            const SizedBox(height: 16),

            _SectionTitle('Items'),
            _ItemsList(order: order),
            const SizedBox(height: 16),

            _SectionTitle('Payment'),
            _PaymentCard(order: order),
            const SizedBox(height: 80),
          ],
        ),
      ),

      floatingActionButton: order.status != OrderStatus.delivered
          ? FloatingActionButton.extended(
              backgroundColor: const Color(0xFF4A7A44),
              foregroundColor: Colors.white,
              onPressed: () => _confirmDelivery(context, order, controller),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Mark Delivered'),
            )
          : null,
    );
  }

  void _confirmDelivery(
    BuildContext ctx,
    OrderModel order,
    OrderController ctrl,
  ) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        title: const Text('Mark as Delivered?'),
        content: Text(
          'Confirm delivery for ${order.customerName}.\n'
          'Balance due: ${Helpers.rupees(order.balanceAmount)}',
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              await ctrl.updateStatus(order.id, OrderStatus.delivered);
              Get.back();
              Get.back();
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final OrderModel order;
  const _HeaderCard({required this.order});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColors.ink,
      borderRadius: BorderRadius.circular(14),
    ),
    padding: const EdgeInsets.all(20),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                order.orderNumber,
                style: const TextStyle(
                  color: AppColors.gold,
                  fontSize: 11,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                order.customerName,
                style: const TextStyle(
                  fontFamily: 'Cormorant',
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _InfoChip(
                    Icons.calendar_today,
                    Helpers.formatDate(order.deliveryDate),
                  ),
                  const SizedBox(width: 8),
                  if (order.priority == OrderPriority.urgent)
                    _InfoChip(
                      Icons.priority_high,
                      'Urgent',
                      color: const Color(0xFFF87171),
                    ),
                ],
              ),
            ],
          ),
        ),
        StatusChip(status: order.status),
      ],
    ),
  );
}

Widget _InfoChip(IconData icon, String text, {Color color = Colors.white54}) =>
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: color, fontSize: 11)),
      ],
    );

class _StatusSelector extends StatelessWidget {
  final OrderModel order;
  final OrderController controller;
  const _StatusSelector({required this.order, required this.controller});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: OrderStatus.values.map((s) {
          final isCurrent = s == order.status;
          return GestureDetector(
            onTap: isCurrent
                ? null
                : () async {
                    await controller.updateStatus(order.id, s);
                    Get.back();
                  },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: isCurrent ? AppColors.ink : AppColors.parch,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isCurrent ? AppColors.gold : AppColors.dust,
                ),
              ),
              child: Text(
                s.name
                    .replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m[0]}')
                    .trim(),
                style: TextStyle(
                  fontSize: 11,
                  color: isCurrent ? AppColors.goldLight : AppColors.stone,
                  fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ),
  );
}

class _ItemsList extends StatelessWidget {
  final OrderModel order;
  const _ItemsList({required this.order});

  @override
  Widget build(BuildContext context) => Card(
    child: ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: order.items.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) {
        final item = order.items[i];
        return ListTile(
          title: Text(
            item.itemName,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            item.workTypeLabel,
            style: const TextStyle(fontSize: 11, color: AppColors.stone),
          ),
          trailing: StatusChip(status: item.status),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
        );
      },
    ),
  );
}

class _PaymentCard extends StatelessWidget {
  final OrderModel order;
  const _PaymentCard({required this.order});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _Row('Total Amount', Helpers.rupees(order.totalAmount)),
          _Row(
            'Advance Paid',
            Helpers.rupees(order.advanceAmount),
            color: const Color(0xFF4A7A44),
          ),
          const Divider(),
          _Row(
            'Balance Due',
            Helpers.rupees(order.balanceAmount),
            bold: true,
            color: order.balanceAmount > 0
                ? AppColors.warning
                : const Color(0xFF4A7A44),
          ),
          if (order.remarks.isNotEmpty)
            Column(
              children: [
                const Divider(),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Remarks: ${order.remarks}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.stone,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    ),
  );

  Widget _Row(String l, String v, {Color? color, bool bold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(l, style: const TextStyle(fontSize: 13, color: AppColors.stone)),
        Text(
          v,
          style: TextStyle(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            color: color ?? AppColors.ink,
          ),
        ),
      ],
    ),
  );
}

Widget _SectionTitle(String t) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: Text(
    t,
    style: const TextStyle(
      fontFamily: 'Cormorant',
      fontSize: 20,
      fontWeight: FontWeight.w300,
    ),
  ),
);
