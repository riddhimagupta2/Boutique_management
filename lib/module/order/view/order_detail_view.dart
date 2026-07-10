import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/models/order_item.dart';
import '../../../core/models/order_model.dart';
import '../../../core/models/payment_model.dart';
import '../../../core/utils/app_helpers.dart';
import '../../../core/widgets/status_chip.dart' hide kOrderStatuses, kStatusLabels;
import '../../../data/repo/order_repo.dart';
import '../../../core/services/pdf_service.dart';
import '../../../core/services/qr_service.dart';
import '../controller/order_cont.dart';

class OrderDetailView extends StatelessWidget {
  const OrderDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final dynamic args = Get.arguments;
    String? orderId;
    if (args is String) {
      orderId = args;
    } else if (args is Map) {
      orderId = args['id']?.toString() ?? args['orderId']?.toString();
    }

    if (orderId == null || orderId.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(
            'Order Detail',
            style: AppTextStyles.display(context).copyWith(fontSize: 20.sp, color: AppColors.ink),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Text(
              'No valid Order ID was provided.',
              style: AppTextStyles.body(context).copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final repo = OrderRepository();
    final ctrl = Get.isRegistered<OrderController>()
        ? Get.find<OrderController>()
        : Get.put(OrderController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Order Detail',
          style: AppTextStyles.display(context).copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
        actions: [
          StreamBuilder<OrderModel?>(
            stream: repo.watchById(orderId),
            builder: (_, snap) {
              final order = snap.data;
              if (order == null) return const SizedBox.shrink();
              return PopupMenuButton<String>(
                onSelected: (v) {
                  if (v == 'edit') ctrl.startEdit(order);
                  if (v == 'delete') ctrl.delete(order.id);
                  if (v == 'pay') ctrl.addPayment(order);
                  if (v == 'qr') QrService.to.showQrSheet(context, order);
                  if (v == 'invoice') PdfService().generateInvoicePdf(order: order);
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit Order')),
                  const PopupMenuItem(value: 'pay', child: Text('Add Payment')),
                  const PopupMenuItem(value: 'qr', child: Text('Track QR Code')),
                  const PopupMenuItem(value: 'invoice', child: Text('Print/Share Invoice')),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete', style: TextStyle(color: Colors.red)),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<OrderModel?>(
        stream: repo.watchById(orderId),
        builder: (_, snap) {
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(20.r),
                child: Text(
                  'Error: ${snap.error}',
                  style: AppTextStyles.body(context).copyWith(color: AppColors.error),
                ),
              ),
            );
          }
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final order = snap.data;
          if (order == null) {
            return Center(
              child: Text(
                'Order not found',
                style: AppTextStyles.body(context).copyWith(color: AppColors.textSecondary),
              ),
            );
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.r),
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
                                child: Text(
                                  order.orderNumber,
                                  style: AppTextStyles.bodyBold(context).copyWith(
                                    fontSize: 16.sp,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ),
                              StatusChip(status: order.status),
                              if (order.priority == 'urgent') ...[
                                SizedBox(width: 8.w),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.overdueLight,
                                    borderRadius: BorderRadius.circular(6.r),
                                  ),
                                  child: Text(
                                    'URGENT',
                                    style: AppTextStyles.caption(context).copyWith(
                                      fontSize: 9.sp,
                                      color: AppColors.overdue,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 12.h),
                          _infoRow(context, Icons.person_outline, order.customerName),
                          SizedBox(height: 6.h),
                          _infoRow(context, Icons.phone_outlined, order.customerMobile),
                          SizedBox(height: 6.h),
                          _infoRow(
                            context,
                            Icons.calendar_today_outlined,
                            'Booked: ${Helpers.formatDate(order.bookingDate)}',
                          ),
                          SizedBox(height: 6.h),
                          _infoRow(
                            context,
                            Icons.local_shipping_outlined,
                            'Delivery: ${Helpers.formatDate(order.deliveryDate)}',
                            color: order.isOverdue ? AppColors.overdue : AppColors.ink,
                          ),
                          if (order.remarks.isNotEmpty) ...[
                            SizedBox(height: 6.h),
                            _infoRow(context, Icons.notes_outlined, order.remarks),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // ── Status Pipeline ──────────────────────────────────────
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'WORKFLOW',
                            style: AppTextStyles.caption(context).copyWith(
                              fontSize: 10.sp,
                              letterSpacing: 2,
                              color: AppColors.stone,
                            ),
                          ),
                          SizedBox(height: 14.h),
                          _StatusPipeline(currentStatus: order.status),
                          SizedBox(height: 16.h),
                          _NextStatusButton(order: order),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // ── Items ────────────────────────────────────────────────
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ITEMS (${order.items.length})',
                            style: AppTextStyles.caption(context).copyWith(
                              fontSize: 10.sp,
                              letterSpacing: 2,
                              color: AppColors.stone,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          ...order.items.map((item) => _ItemRow(item: item)),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // ── Payment ──────────────────────────────────────────────
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PAYMENT',
                            style: AppTextStyles.caption(context).copyWith(
                              fontSize: 10.sp,
                              letterSpacing: 2,
                              color: AppColors.stone,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              _paymentTile(
                                context,
                                'Total',
                                Helpers.rupees(order.totalAmount),
                                AppColors.ink,
                              ),
                              _paymentTile(
                                context,
                                'Advance',
                                Helpers.rupees(order.advanceAmount),
                                AppColors.sage,
                              ),
                              _paymentTile(
                                context,
                                'Balance',
                                Helpers.rupees(order.balanceAmount),
                                order.balanceAmount > 0 ? AppColors.warning : AppColors.sage,
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          StreamBuilder<List<PaymentModel>>(
                            stream: ctrl.paymentsForOrder(order.id),
                            builder: (_, snap) {
                              if (!snap.hasData || snap.data!.isEmpty) {
                                return Text(
                                  'No payments recorded',
                                  style: AppTextStyles.body(context).copyWith(
                                    color: AppColors.stone,
                                    fontSize: 12.sp,
                                  ),
                                );
                              }
                              return Column(
                                children: snap.data!.map((p) {
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 6.h),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.check_circle_outline,
                                          size: 14.sp,
                                          color: AppColors.sage,
                                        ),
                                        SizedBox(width: 6.w),
                                        Text(
                                          '${Helpers.rupees(p.amount)}  ·  ${p.method.toUpperCase()}  ·  ${Helpers.formatDate(p.date)}',
                                          style: AppTextStyles.body(context).copyWith(
                                            fontSize: 11.sp,
                                            color: AppColors.stone,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                          SizedBox(height: 10.h),
                          if (order.balanceAmount > 0)
                            OutlinedButton.icon(
                              onPressed: () => ctrl.addPayment(order),
                              icon: Icon(Icons.add, size: 16.sp),
                              label: const Text('Add Payment'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.goldDark,
                                side: const BorderSide(color: AppColors.gold),
                                minimumSize: Size(double.infinity, 44.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 80.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.dust),
      ),
      child: child,
    );
  }

  Widget _infoRow(BuildContext context, IconData icon, String text, {Color? color}) {
    return Row(
      children: [
        Icon(icon, size: 15.sp, color: color ?? AppColors.stone),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.body(context).copyWith(
              fontSize: 13.sp,
              color: color ?? AppColors.ink,
            ),
          ),
        ),
      ],
    );
  }

  Widget _paymentTile(BuildContext context, String label, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: AppTextStyles.caption(context).copyWith(
              fontSize: 9.sp,
              color: AppColors.stone,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: AppTextStyles.bodyBold(context).copyWith(
              fontSize: 13.sp,
              color: color,
            ),
          ),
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
      height: 60.h,
      child: ListView.builder(
        shrinkWrap: true,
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
                    width: 28.w,
                    height: 28.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDone ? AppColors.gold : AppColors.dust,
                      border: isCurrent ? Border.all(color: AppColors.goldDark, width: 2.r) : null,
                    ),
                    child: Icon(
                      isDone ? Icons.check : Icons.circle_outlined,
                      size: 14.sp,
                      color: isDone ? AppColors.ink : AppColors.stone,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  SizedBox(
                    width: 60.w,
                    child: Text(
                      kStatusLabels[s] ?? s,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption(context).copyWith(
                        fontSize: 8.sp,
                        color: isDone ? AppColors.ink : AppColors.stone,
                        fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                      ),
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
              if (i < kOrderStatuses.length - 1)
                Container(
                  width: 16.w,
                  height: 2.h,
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
        padding: EdgeInsets.symmetric(vertical: 10.h),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: AppColors.sage, size: 18.sp),
            SizedBox(width: 8.w),
            Text(
              'Order Delivered',
              style: AppTextStyles.bodyBold(context).copyWith(
                color: AppColors.sage,
                fontSize: 13.sp,
              ),
            ),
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
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
              padding: EdgeInsets.symmetric(vertical: 12.h),
            ),
            child: Text(
              'Mark as ${kStatusLabels[nextStatus]}',
              style: AppTextStyles.caption(context).copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 12.sp,
              ),
            ),
          ),
        ),
        if (currentIdx > 0) ...[
          SizedBox(width: 10.w),
          OutlinedButton(
            onPressed: () => ctrl.updateStatus(order.id, kOrderStatuses[currentIdx - 1]),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(44.w, 44.h),
              side: const BorderSide(color: AppColors.dust),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
            ),
            child: Icon(Icons.undo, size: 18.sp, color: AppColors.stone),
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
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(Icons.fiber_manual_record, size: 8.sp, color: AppColors.gold),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              '${item.itemName}  ·  ${item.workType}',
              style: AppTextStyles.body(context).copyWith(fontSize: 13.sp, color: AppColors.ink),
            ),
          ),
          if (item.price > 0)
            Text(
              Helpers.rupees(item.price),
              style: AppTextStyles.bodyBold(context).copyWith(
                fontSize: 12.sp,
                color: AppColors.stone,
              ),
            ),
        ],
      ),
    );
  }
}