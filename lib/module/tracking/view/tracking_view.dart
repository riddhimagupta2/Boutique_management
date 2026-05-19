import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/services/firestore_service.dart';
import '../../../core/widgets/custom_chip.dart';
import '../../../core/widgets/wrokflow.dart';
import '../../../data/models/order_model.dart';

class TrackingView extends StatefulWidget {
  const TrackingView({super.key});

  @override
  State<TrackingView> createState() => _TrackingViewState();
}

class _TrackingViewState extends State<TrackingView> {
  final FirestoreService _db = Get.find();
  OrderModel? order;
  bool loading = true;
  bool notFound = false;

  @override
  void initState() {
    super.initState();
    _loadOrder();
  }

  Future<void> _loadOrder() async {
    final token = Get.parameters['token'] ?? '';
    if (token.isEmpty) {
      setState(() => notFound = true);
      return;
    }
    final doc = await _db.getOrderByToken(token);
    setState(() {
      loading = false;
      if (doc == null) {
        notFound = true;
        return;
      }
      order = OrderModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (notFound)
      return const Scaffold(body: Center(child: Text('Order not found')));

    final o = order!;
    final fmt = DateFormat('dd MMM yyyy');

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F4),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header card
            _TrackingHeader(order: o, fmt: fmt),
            const SizedBox(height: 16),
            // Workflow progress
            Workflow(currentStatus: o.status),
            const SizedBox(height: 16),
            // Payment summary
            _PaymentCard(order: o),
          ],
        ),
      ),
    );
  }
}

class _TrackingHeader extends StatelessWidget {
  final OrderModel order;
  final DateFormat fmt;
  const _TrackingHeader({required this.order, required this.fmt});

  @override
  Widget build(BuildContext context) => Card(
    color: const Color(0xFF1A1410),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SILHOUETTE BOUTIQUE',
            style: TextStyle(
              color: Color(0xFFE8B84B),
              fontSize: 11,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            order.customerName,
            style: const TextStyle(
              fontFamily: 'Cormorant',
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${order.orderNumber}  ·  Delivery: ${fmt.format(order.deliveryDate)}',
            style: const TextStyle(color: Colors.white54, fontSize: 13),
          ),
          const SizedBox(height: 12),
          StatusChip(status: order.status),
        ],
      ),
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
          _PayRow('Total', 'Rs. ${order.totalAmount.toStringAsFixed(0)}'),
          _PayRow('Advance', 'Rs. ${order.advanceAmount.toStringAsFixed(0)}'),
          const Divider(),
          _PayRow(
            'Balance Due',
            'Rs. ${order.balanceAmount.toStringAsFixed(0)}',
            highlight: order.balanceAmount > 0,
          ),
        ],
      ),
    ),
  );
}

Widget _PayRow(String label, String value, {bool highlight = false}) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 4),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label),
      Text(
        value,
        style: TextStyle(
          fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
          color: highlight ? const Color(0xFFC07A52) : null,
        ),
      ),
    ],
  ),
);
