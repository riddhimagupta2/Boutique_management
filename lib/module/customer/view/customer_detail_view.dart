import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
                fontSize: 20.sp,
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
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile card
                  Container(
                    padding: EdgeInsets.all(20.r),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.dust),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30.r,
                          backgroundColor: AppColors.goldLight,
                          child: Text(
                            c.name[0].toUpperCase(),
                            style: GoogleFonts.poppins(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.goldDark),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(c.name,
                                  style: GoogleFonts.poppins(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.ink)),
                              if (c.mobile.isNotEmpty)
                                Text(c.mobile,
                                    style: GoogleFonts.poppins(
                                        color: AppColors.stone, fontSize: 13.sp)),
                              if (c.address.isNotEmpty)
                                Text(c.address,
                                    style: GoogleFonts.poppins(
                                        color: AppColors.stone, fontSize: 12.sp)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Measurements
                  if (c.measurements.isNotEmpty) ...[
                    _buildMeasurements(c.measurements),
                    SizedBox(height: 16.h),
                  ],

                  // Notes
                  if (c.notes.isNotEmpty) ...[
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.parch,
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(color: AppColors.dust),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('NOTES',
                              style: GoogleFonts.montserrat(
                                  fontSize: 10.sp,
                                  letterSpacing: 2,
                                  color: AppColors.stone)),
                          SizedBox(height: 6.h),
                          Text(c.notes,
                              style: GoogleFonts.poppins(
                                  color: AppColors.ink, fontSize: 13.sp)),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],

                  // Order history
                  Text('ORDER HISTORY',
                      style: GoogleFonts.montserrat(
                          fontSize: 10.sp,
                          letterSpacing: 2,
                          color: AppColors.stone,
                          fontWeight: FontWeight.w600)),
                  SizedBox(height: 10.h),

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
                  SizedBox(height: 80.h),
                ],
              ),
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
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.dust),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('MEASUREMENTS',
              style: GoogleFonts.montserrat(
                  fontSize: 10.sp, letterSpacing: 2, color: AppColors.stone)),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 8.h,
            children: entries.map((e) {
              return Container(
                padding:
                EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.parch,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  '${_capitalize(e.key)}: ${e.value}"',
                  style: GoogleFonts.poppins(
                      fontSize: 12.sp, color: AppColors.ink),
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
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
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
                          fontSize: 13.sp,
                          color: AppColors.ink)),
                  SizedBox(height: 2.h),
                  Text(
                    'Delivery: ${Helpers.formatDate(order.deliveryDate)}',
                    style: GoogleFonts.poppins(
                        fontSize: 11.sp, color: AppColors.stone),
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