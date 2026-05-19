import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_routes.dart';
import '../../../config/utils/app_colours.dart';
import '../../../core/widgets/oder_list.dart';
import '../../../data/controller/order_cont.dart';

class OrdersView extends GetView<OrderController> {
  const OrdersView({super.key});

  static const _filters = ['all', 'today', 'urgent', 'delayed'];
  static const _labels = ['All', 'Today', 'Urgent', 'Delayed'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Obx(
            () => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: List.generate(_filters.length, (i) {
                  final active = controller.selectedFilter.value == _filters[i];
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(_labels[i]),
                      selected: active,
                      onSelected: (_) =>
                          controller.selectedFilter.value = _filters[i],
                      selectedColor: AppColors.ink,
                      labelStyle: TextStyle(
                        color: active ? AppColors.goldLight : AppColors.stone,
                        fontSize: 12,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredOrders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) => OrderListTile(
                  order: controller.filteredOrders[i],
                  onTap: () => Get.toNamed(
                    AppRoutes.orderDetail,
                    arguments: controller.filteredOrders[i],
                  ),
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(AppRoutes.orderForm),
        label: const Text('New Order'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
