import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_size.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/dashboard_header.dart';
import '../../../core/widgets/recent_card.dart';
import '../../../core/widgets/revenue_banner.dart';
import '../controller/dashboard_cont.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      StatCard(
        title: "Today's Deliveries",
        value: controller.todayDeliveries.value.toString(),
        icon: Icons.local_shipping_outlined,
        color: AppColors.warning,
      ),
      StatCard(
        title: "Overdue Orders",
        value: controller.overdueOrders.value.toString(),
        icon: Icons.warning_amber_rounded,
        color: AppColors.error,
      ),
      StatCard(
        title: "Orders This Week",
        value: controller.thisWeekOrders.value.toString(),
        icon: Icons.calendar_month_outlined,
        color: AppColors.success,
      ),
      StatCard(
        title: "Work In Progress",
        value: controller.inProgress.value.toString(),
        icon: Icons.timelapse_rounded,
        color: AppColors.info,
      ),
    ];


    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(35.h),
        child: const DashboardHeader(),
      ),

      body: Obx(() {
        if (controller.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: controller.loadDashboard,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              AppSizes.screenPadding(context),
              0,
              AppSizes.screenPadding(context),
              20.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Business Overview",
                  style: AppTextStyles.display(context),
                ),

                SizedBox(height: 6.h),

                Text(
                  "Manage customers, orders and revenue from one place.",
                  style: AppTextStyles.body(
                    context,
                  ).copyWith(color: AppColors.textSecondary),
                ),

                SizedBox(height: 22.h),

                RevenueBanner(
                  revenue: controller.revenue.value,
                  customers: controller.customers.value,
                  growth: 18.4,
                  orders: controller.thisWeekOrders.value,
                ),

                SizedBox(height: 24.h),

                Wrap(
                  spacing: 14.w,
                  runSpacing: 14.h,
                  children: stats.map((card) {
                    return SizedBox(
                      width: (MediaQuery.of(context).size.width -
                          (AppSizes.screenPadding(context) * 2) -
                          14.w) /
                          2,
                      child: card,
                    );
                  }).toList(),
                ),

                SizedBox(height: 25.h),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Recent Orders",
                        style: AppTextStyles.heading(context),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.toNamed('/orders'),
                      child: Text(
                        "View All",
                        style: AppTextStyles.body(context).copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 5.h),

                RecentOrders(orders: controller.recentOrders),

              ],
            ),
          ),
        );
      }),
    );
  }
}
