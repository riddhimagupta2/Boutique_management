import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/order_item.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/app_helpers.dart';
import '../../../core/widgets/status_chip.dart' hide kStatusLabels, kOrderStatuses;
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
        child: const Icon(Icons.add,color: Colors.white),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      body: SafeArea(

        child: Obx(() {

          final orders = controller.filtered;
          final currentFilter = controller.filterStatus.value;

          return Column(

            children: [

              //----------------------------------
              // HEADER
              //----------------------------------

              Padding(
                padding: const EdgeInsets.fromLTRB(20,20,20,12),

                child: Row(

                  children: [

                    Text(
                      "Orders",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6),

                      decoration: BoxDecoration(
                        color: AppColors.goldLight,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        "${orders.length}",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              //----------------------------------
              // SEARCH
              //----------------------------------

              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20),

                child: TextField(

                  controller: controller.searchCtrl,

                  decoration: InputDecoration(
                    hintText: "Search Orders",
                    prefixIcon: const Icon(Icons.search),

                    suffixIcon: controller.searchCtrl.text.isEmpty
                        ? null
                        : IconButton(
                      onPressed: () {
                        controller.searchCtrl.clear();
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              //----------------------------------
              // FILTERS
              //----------------------------------

              SizedBox(

                height: 38,

                child: ListView(

                  scrollDirection: Axis.horizontal,

                  padding:
                  const EdgeInsets.symmetric(horizontal: 20),

                  children: [

                    _filterChip("all", currentFilter),

                    ...kOrderStatuses.map(
                          (e) => _filterChip(e, currentFilter),
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 10),

              //----------------------------------
              // LIST
              //----------------------------------

              Expanded(

                child: orders.isEmpty

                    ? Center(

                  child: Text(
                    "No Orders Found",
                    style: GoogleFonts.poppins(),
                  ),
                )

                    : ListView.builder(

                  padding:
                  const EdgeInsets.symmetric(horizontal: 20),

                  itemCount: orders.length,

                  itemBuilder: (_, i) {

                    return Padding(

                      padding:
                      const EdgeInsets.only(bottom: 10),

                      child: _OrderCard(
                        order: orders[i],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _filterChip(
      String status,
      String selected,
      ) {

    final active = status == selected;

    return Padding(

      padding: const EdgeInsets.only(right: 8),

      child: GestureDetector(

        onTap: () {
          Get.find<OrderController>().setFilter(status);
        },

        child: Container(

          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),

          decoration: BoxDecoration(

            color: active
                ? AppColors.ink
                : Colors.white,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(
              color: active
                  ? AppColors.ink
                  : AppColors.dust,
            ),
          ),

          child: Text(

            status == "all"
                ? "All"
                : (kStatusLabels[status] ?? status),

            style: GoogleFonts.poppins(

              color: active
                  ? Colors.white
                  : Colors.black,

              fontSize: 12,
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
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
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
                // Priority dot
                if (order.priority == 'urgent')
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: const BoxDecoration(
                      color: AppColors.overdue,
                      shape: BoxShape.circle,
                    ),
                  ),
                Expanded(
                  child: Text(order.orderNumber,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.ink)),
                ),
                StatusChip(status: order.status),
                const SizedBox(width: 8),
                PopupMenuButton<String>(
                  onSelected: (v) {
                    if (v == 'edit') ctrl.startEdit(order);
                    if (v == 'delete') ctrl.delete(order.id);
                    if (v == 'pay') ctrl.addPayment(order);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit')),
                    const PopupMenuItem(value: 'pay', child: Text('Add Payment')),
                    const PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete',
                            style: TextStyle(color: Colors.red))),
                  ],
                  icon: const Icon(Icons.more_vert,
                      color: AppColors.stone, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.person_outline,
                    size: 14, color: AppColors.stone),
                const SizedBox(width: 4),
                Text(order.customerName,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.stone)),
                const Spacer(),
                Icon(Icons.calendar_today_outlined,
                    size: 13,
                    color: isOverdue ? AppColors.overdue : AppColors.stone),
                const SizedBox(width: 4),
                Text(
                  Helpers.deliveryLabel(order.deliveryDate),
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isOverdue
                          ? AppColors.overdue
                          : AppColors.stone,
                      fontWeight: isOverdue ? FontWeight.w600 : FontWeight.w400),
                ),
              ],
            ),
            if (order.items.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: order.items
                    .take(3)
                    .map((item) => Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.parch,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${item.itemName} · ${item.workType}',
                    style: GoogleFonts.poppins(
                        fontSize: 10, color: AppColors.stone),
                  ),
                ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                _amtBadge('Total', order.totalAmount, AppColors.ink),
                const SizedBox(width: 8),
                _amtBadge('Advance', order.advanceAmount, AppColors.sage),
                const SizedBox(width: 8),
                _amtBadge('Balance', order.balanceAmount,
                    order.balanceAmount > 0 ? AppColors.warning : AppColors.sage),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _amtBadge(String label, double amount, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$label: ${Helpers.rupees(amount)}',
        style: GoogleFonts.poppins(fontSize: 10, color: color,
            fontWeight: FontWeight.w600),
      ),
    );
  }
}