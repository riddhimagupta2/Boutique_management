import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/theme/app_colour.dart';
import '../../module/dashboard/controller/dashboard_cont.dart';

class BottomNav extends GetView<DashboardController> {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => BottomAppBar(
        height: 72,
        elevation: 12,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            _navItem(
              icon: Icons.dashboard_outlined,
              label: "Dashboard",
              index: 0,
            ),

            _navItem(
              icon: Icons.shopping_bag_outlined,
              label: "Orders",
              index: 1,
            ),

            const SizedBox(width: 40),

            _navItem(
              icon: Icons.people_outline,
              label: "Customers",
              index: 2,
            ),

            _navItem(
              icon: Icons.person_outline,
              label: "Profile",
              index: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final selected = controller.currentIndex.value == index;

    return InkWell(
      onTap: () => controller.changeTab(index),
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 24,
              color: selected
                  ? AppColors.gold
                  : Colors.grey,
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: selected
                    ? AppColors.gold
                    : Colors.grey,
              ),
            )
          ],
        ),
      ),
    );
  }
}