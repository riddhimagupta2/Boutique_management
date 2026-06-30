import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../config/theme/app_colour.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/custom card.dart';
import '../../../core/widgets/dashboard_header.dart';
import '../../../core/widgets/recent_card.dart';
import '../controller/dashboard_cont.dart';


class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,

        onPressed: () {
          Get.toNamed('/addOrder');
        },

        child: const Icon(Icons.add, color: Colors.white),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: const BottomNav(),

      body: SafeArea(
        child: Obx(() {
          if (controller.loading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const DashboardHeader(),

                const SizedBox(height: 25),

                Text(
                  "Good morning, Fatima",
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 30,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Here is what is happening with your atelier today.",

                  style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                ),

                const SizedBox(height: 30),

                GridView.count(
                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  crossAxisCount: 2,

                  crossAxisSpacing: 16,

                  mainAxisSpacing: 16,

                  childAspectRatio: 1.15,

                  children: [
                    StatCard(
                      title: "Today's Deliveries",

                      value: controller.todayDeliveries.value.toString(),

                      topColor: AppColors.warning,
                    ),

                    StatCard(
                      title: "Overdue",

                      value: controller.pendingOrders.value.toString(),

                      topColor: AppColors.overdue,
                    ),

                    StatCard(
                      title: "This Week",

                      value: controller.thisWeekOrders.value.toString(),

                      topColor: AppColors.success,
                    ),

                    StatCard(
                      title: "In Progress",

                      value: controller.inProgress.value.toString(),

                      topColor: AppColors.progress,
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                RecentOrdersTable(
                  orders: controller.recentOrders,

                  onViewAll: () {
                    Get.toNamed('/orders');
                  },
                ),

                const SizedBox(height: 100),
              ],
            ),
          );
        }),
      ),
    );
  }
}
