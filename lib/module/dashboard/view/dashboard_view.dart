import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_size.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/utils/app_helpers.dart';

import '../../../core/widgets/custom card.dart';
import '../../../core/widgets/dashboard_header.dart';
import '../../../core/widgets/recent_card.dart';
import '../../../core/widgets/revenue_banner.dart';

import '../controller/dashboard_cont.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(() {
          if (controller.loading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final width = MediaQuery.of(context).size.width;

          int crossAxisCount = 2;

          if (width >= 1200) {
            crossAxisCount = 4;
          } else if (width >= 700) {
            crossAxisCount = 3;
          }

          return RefreshIndicator(
            onRefresh: controller.loadDashboard,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.screenPadding(context),
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Header
                  const DashboardHeader(),

                  AppHelpers.h24,

                  /// Greeting
                  Text(
                    "${AppHelpers.greeting()} 👋",
                    style: AppTextStyles.display(context),
                  ),

                  AppHelpers.h8,

                  Text(
                    AppHelpers.greetingMessage(),
                    style: AppTextStyles.body(context).copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  AppHelpers.h4,

                  Text(
                    AppHelpers.today(),
                    style: AppTextStyles.small(context),
                  ),

                  AppHelpers.h32,

                  /// Statistics Cards
                  GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: width < 600 ? 1.1 : 1.25,
                    children: [
                      StatCard(
                        title: "Today's Deliveries",
                        value: controller.todayDeliveries.value.toString(),
                        icon: Icons.local_shipping_outlined,
                        color: AppColors.warning,
                      ),

                      StatCard(
                        title: "Overdue",
                        value: controller.overdueOrders.value.toString(),
                        icon: Icons.warning_amber_rounded,
                        color: AppColors.error,
                      ),

                      StatCard(
                        title: "This Week",
                        value: controller.thisWeekOrders.value.toString(),
                        icon: Icons.calendar_month_outlined,
                        color: AppColors.success,
                      ),

                      StatCard(
                        title: "In Progress",
                        value: controller.inProgress.value.toString(),
                        icon: Icons.timelapse,
                        color: AppColors.info,
                      ),
                    ],
                  ),

                  AppHelpers.h32,

                  /// Revenue Banner
                  RevenueBanner(
                    revenue: controller.revenue.value,
                    customers: controller.customers.value,
                    growth: 18.4,
                    orders: controller.thisWeekOrders.value,
                  ),

                  AppHelpers.h32,

                  /// Recent Orders Header
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Recent Orders",
                          style: AppTextStyles.heading(context),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.toNamed('/orders');
                        },
                        child: const Text("View All"),
                      ),
                    ],
                  ),

                  AppHelpers.h16,

                  /// Recent Orders List
                  RecentOrders(
                    orders: controller.recentOrders,
                  ),

                  AppHelpers.h40,
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}