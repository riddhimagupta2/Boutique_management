import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colour.dart';
import '../../config/theme/app_size.dart';
import '../../config/routing/app_routes.dart';
import '../models/order_model.dart';
import '../utils/app_helpers.dart';
import 'status_chip.dart';

class RecentOrders extends StatelessWidget {
  final RxList<QueryDocumentSnapshot> orders;
  const RecentOrders({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (orders.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text('No orders yet', style: GoogleFonts.poppins(color: AppColors.textSecondary)),
          ),
        );
      }
      return Column(
        children: orders.map((doc) {
          final o = OrderModel.fromDoc(doc);
          return GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.orderDetail, arguments: o.id),
            child: Container(
              margin: EdgeInsets.only(bottom: AppSizes.cardGap(context) - 4),
              padding: EdgeInsets.all(AppSizes.cardGap(context)),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(o.orderNumber,
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textPrimary)),
                        const SizedBox(height: 2),
                        Text(o.customerName,
                            style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      StatusChip(status: o.status),
                      const SizedBox(height: 4),
                      Text(
                        AppHelpers.deliveryLabel(o.deliveryDate),
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: AppHelpers.deliveryColor(o.deliveryDate, o.isDelivered),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      );
    });
  }
}