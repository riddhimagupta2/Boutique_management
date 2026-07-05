import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/customer_model.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/app_helpers.dart';
import '../../../data/repo/customer_repo.dart';
import '../../../core/widgets/status_chip.dart';

class CustomerDetailView extends StatelessWidget {
  const CustomerDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final customerId = Get.arguments as String;
    final repo = CustomerRepository();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Customer Details',
            style: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.bold, color: AppColors.ink)),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
      ),
      body: FutureBuilder<CustomerModel?>(
        future: repo.getById(customerId),
        builder: (_, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final c = snap.data;
          if (c == null) {
            return const Center(child: Text('Customer not found'));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.dust),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.goldLight,
                        child: Text(
                          c.name[0].toUpperCase(),
                          style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.goldDark),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c.name,
                                style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.ink)),
                            if (c.mobile.isNotEmpty)
                              Text(c.mobile,
                                  style: GoogleFonts.poppins(
                                      color: AppColors.stone, fontSize: 13)),
                            if (c.address.isNotEmpty)
                              Text(c.address,
                                  style: GoogleFonts.poppins(
                                      color: AppColors.stone, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Measurements
                if (c.measurements.isNotEmpty) ...[
                  _buildMeasurements(c.measurements),
                  const SizedBox(height: 16),
                ],

                // Notes
                if (c.notes.isNotEmpty) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.parch,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.dust),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('NOTES',
                            style: GoogleFonts.montserrat(
                                fontSize: 10,
                                letterSpacing: 2,
                                color: AppColors.stone)),
                        const SizedBox(height: 6),
                        Text(c.notes,
                            style: GoogleFonts.poppins(
                                color: AppColors.ink, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Order history
                Text('ORDER HISTORY',
                    style: GoogleFonts.montserrat(
                        fontSize: 10,
                        letterSpacing: 2,
                        color: AppColors.stone,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),

                StreamBuilder(
                  stream: repo.orderHistory(customerId),
                  builder: (_, snap) {
                    if (!snap.hasData) {
                      return const Center(
                          child: CircularProgressIndicator(strokeWidth: 1.5));
                    }
                    final orders = snap.data!
                        .map((d) => OrderModel.fromDoc(d))
                        .toList();
                    if (orders.isEmpty) {
                      return Center(
                          child: Text('No orders yet',
                              style: GoogleFonts.poppins(
                                  color: AppColors.stone)));
                    }
                    return Column(
                      children: orders
                          .map((o) => _OrderHistoryTile(order: o))
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 80),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMeasurements(Map<String, dynamic> m) {
    final entries = m.entries
        .where((e) => e.value.toString().isNotEmpty)
        .toList();
    if (entries.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.dust),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('MEASUREMENTS',
              style: GoogleFonts.montserrat(
                  fontSize: 10, letterSpacing: 2, color: AppColors.stone)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: entries.map((e) {
              return Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.parch,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${_capitalize(e.key)}: ${e.value}"',
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: AppColors.ink),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _OrderHistoryTile extends StatelessWidget {
  final OrderModel order;
  const _OrderHistoryTile({required this.order});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed('/order-detail', arguments: order.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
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
                          fontSize: 13,
                          color: AppColors.ink)),
                  const SizedBox(height: 2),
                  Text(
                    'Delivery: ${Helpers.formatDate(order.deliveryDate)}',
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.stone),
                  ),
                ],
              ),
            ),
            StatusChip(status: order.status),
          ],
        ),
      ),
    );
  }
}