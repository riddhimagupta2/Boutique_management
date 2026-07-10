import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/order_item.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/app_helpers.dart';
import '../../../core/widgets/status_chip.dart'
    hide kStatusLabels, kOrderStatuses;
import '../controller/order_cont.dart';

class OrdersView extends GetView<OrderController> {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: controller.startAdd,
        child: Icon(Icons.add, color: Colors.white, size: 24.sp),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: SafeArea(
        child: Obx(() {
          if (controller.initialLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          final orders = controller.filtered;
          final currentFilter = controller.filterStatus.value;

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 12.h),
                child: Row(
                  children: [
                    Text(
                      "Orders",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.ink,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.goldLight,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        "${orders.length}",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: TextField(
                  controller: controller.searchCtrl,
                  decoration: InputDecoration(
                    hintText: "Search Orders",
                    prefixIcon: Icon(Icons.search, size: 20.sp),
                    suffixIcon: controller.searchCtrl.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              controller.searchCtrl.clear();
                            },
                            icon: Icon(Icons.close, size: 20.sp),
                          ),
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              SizedBox(
                height: 38.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  children: [
                    _filterChip("all", currentFilter),
                    ...kOrderStatuses.map((e) => _filterChip(e, currentFilter)),
                  ],
                ),
              ),

              SizedBox(height: 10.h),

              Expanded(
                child: orders.isEmpty
                    ? Center(
                        child: Text(
                          "No Orders Found",
                          style: GoogleFonts.poppins(fontSize: 14.sp),
                        ),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final width = constraints.maxWidth;
                          if (width > 600) {
                            final columns = width > 900 ? 3 : 2;
                            return GridView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 10.h,
                              ),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    crossAxisSpacing: 16.w,
                                    mainAxisSpacing: 16.h,
                                    childAspectRatio: width > 900 ? 1.4 : 1.3,
                                  ),
                              itemCount: orders.length,
                              itemBuilder: (_, i) =>
                                  _OrderCard(order: orders[i]),
                            );
                          } else {
                            return ListView.builder(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              itemCount: orders.length,
                              itemBuilder: (_, i) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  child: _OrderCard(order: orders[i]),
                                );
                              },
                            );
                          }
                        },
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _filterChip(String status, String selected) {
    final active = status == selected;

    return Padding(
      padding: EdgeInsets.only(right: 8.w),
      child: GestureDetector(
        onTap: () {
          Get.find<OrderController>().setFilter(status);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: active ? AppColors.ink : Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: active ? AppColors.ink : AppColors.dust),
          ),
          child: Text(
            status == "all" ? "All" : (kStatusLabels[status] ?? status),
            style: GoogleFonts.poppins(
              color: active ? Colors.white : Colors.black,
              fontSize: 12.sp,
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OrderModel order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OrderController>();
    final isOverdue = order.isOverdue;

    return GestureDetector(
      onTap: () => Get.toNamed('/order-detail', arguments: order.id),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isOverdue ? AppColors.overdueLight : AppColors.dust,
            width: isOverdue ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (order.priority == 'urgent')
                  Container(
                    width: 8.w,
                    height: 8.h,
                    margin: EdgeInsets.only(right: 6.w),
                    decoration: const BoxDecoration(
                      color: AppColors.overdue,
                      shape: BoxShape.circle,
                    ),
                  ),
                Expanded(
                  child: Text(
                    order.orderNumber,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.sp,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                StatusChip(status: order.status),
                SizedBox(width: 8.w),
                PopupMenuButton<String>(
                  onSelected: (v) {
                    if (v == 'edit') ctrl.startEdit(order);
                    if (v == 'delete') ctrl.delete(order.id);
                    if (v == 'pay') ctrl.addPayment(order);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit')),
                    const PopupMenuItem(
                      value: 'pay',
                      child: Text('Add Payment'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Delete',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                  icon: Icon(
                    Icons.more_vert,
                    color: AppColors.stone,
                    size: 18.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.person_outline, size: 14.sp, color: AppColors.stone),
                SizedBox(width: 4.w),
                Text(
                  order.customerName,
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: AppColors.stone,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.calendar_today_outlined,
                  size: 13.sp,
                  color: isOverdue ? AppColors.overdue : AppColors.stone,
                ),
                SizedBox(width: 4.w),
                Text(
                  Helpers.deliveryLabel(order.deliveryDate),
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: isOverdue ? AppColors.overdue : AppColors.stone,
                    fontWeight: isOverdue ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
            if (order.items.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Wrap(
                spacing: 6.w,
                runSpacing: 4.h,
                children: order.items
                    .take(3)
                    .map(
                      (item) => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.parch,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          '${item.itemName} · ${item.workType}',
                          style: GoogleFonts.poppins(
                            fontSize: 10.sp,
                            color: AppColors.stone,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            SizedBox(height: 8.h),
            Row(
              children: [
                _amtBadge('Total', order.totalAmount, AppColors.ink),
                SizedBox(width: 5.w),
                _amtBadge('Advance', order.advanceAmount, AppColors.sage),
                SizedBox(width: 5.w),
                _amtBadge(
                  'Balance',
                  order.balanceAmount,
                  order.balanceAmount > 0 ? AppColors.warning : AppColors.sage,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _amtBadge(String label, double amount, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        '$label: ${Helpers.rupees(amount)}',
        style: GoogleFonts.poppins(
          fontSize: 10.sp,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
