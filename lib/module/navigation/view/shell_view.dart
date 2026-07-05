import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_responsive.dart';
import '../../customer/view/customers_view.dart';
import '../../dashboard/view/dashboard_view.dart';
import '../../deliveries/view/deliveries_view.dart';
import '../../order/view/orders_view.dart';

import '../../profile/binding/profile_view.dart';
import '../../report/binding/reports_view.dart';
import '../controller/shell_controller.dart';
import '../widgets/bottom_nav.dart';

class ShellView extends GetView<ShellController> {
  const ShellView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColors.background,
        extendBody: true,

        resizeToAvoidBottomInset: true,

        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: context.maxContentWidth),
              child: PageView(
                controller: controller.pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  DashboardView(),
                  OrdersView(),
                  CustomersView(),
                  DeliveriesView(),
                  ReportsView(),
                ],
              ),
            ),
          ),
        ),

        floatingActionButton: _fab(controller.currentIndex.value),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

        bottomNavigationBar: BoutiqueBottomNavigation(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,
        ),
      );
    });
  }

  Widget? _fab(int index) {
    switch (index) {
      case 0:
      case 1:
        return FloatingActionButton(
          heroTag: "orderFab",
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          child: const Icon(Icons.add),
          onPressed: () {
            Get.toNamed("/order-form");
          },
        );

      case 2:
        return FloatingActionButton(
          heroTag: "customerFab",
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          child: const Icon(Icons.person_add),
          onPressed: () {
            Get.toNamed("/customer-form");
          },
        );

      default:
        return null;
    }
  }
}
