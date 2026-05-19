import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/app_routes.dart';
import '../../../config/app_size.dart';
import '../../../core/widgets/custom card.dart';
import '../../../data/controller/dashboard_cont.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F4),
      body: ResponsiveLayout(
        mobile: _MobileDashboard(controller: controller),
        tablet: _TabletDashboard(controller: controller),
        desktop: _DesktopDashboard(controller: controller),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(AppRoutes.orderForm),
        label: const Text('New Order'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

SliverAppBar _buildAppBar() => SliverAppBar(
  title: const Text(
    'Dashboard',
    style: TextStyle(
      fontFamily: 'Cormorant',
      fontSize: 26,
      fontWeight: FontWeight.w300,
    ),
  ),
  floating: true,
  snap: true,
  elevation: 0,
  backgroundColor: const Color(0xFFFAF8F4),
);

class _MobileDashboard extends StatelessWidget {
  final DashboardController controller;
  const _MobileDashboard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _StatsGrid(controller: controller, crossAxisCount: 2),
              const SizedBox(height: 20),
              _SectionTitle("Today's Deliveries"),
              _TodayList(controller: controller),
              const SizedBox(height: 20),
              _SectionTitle('Recent Orders'),
              _RecentOrders(controller: controller),
            ]),
          ),
        ),
      ],
    );
  }
}

class _TabletDashboard extends StatelessWidget {
  final DashboardController controller;
  const _TabletDashboard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(),
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _StatsGrid(controller: controller, crossAxisCount: 2),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle("Today's Deliveries"),
                        _TodayList(controller: controller),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle('Recent Orders'),
                        _RecentOrders(controller: controller),
                      ],
                    ),
                  ),
                ],
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _DesktopDashboard extends StatelessWidget {
  final DashboardController controller;
  const _DesktopDashboard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 240, child: _SidebarNav()),

        Expanded(
          child: CustomScrollView(
            slivers: [
              _buildAppBar(),
              SliverPadding(
                padding: const EdgeInsets.all(24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _StatsGrid(controller: controller, crossAxisCount: 4),
                    const SizedBox(height: 24),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: _RecentOrders(controller: controller),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 2,
                          child: _TodayList(controller: controller),
                        ),
                      ],
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SidebarNav extends StatelessWidget {
  const _SidebarNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0EDE6),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Menu',
                style: TextStyle(
                  fontFamily: 'Cormorant',
                  fontSize: 22,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
            _NavItem(
              icon: Icons.dashboard_outlined,
              label: 'Dashboard',
              onTap: () {},
            ),
            _NavItem(
              icon: Icons.list_alt_outlined,
              label: 'Orders',
              onTap: () => Get.toNamed(AppRoutes.orderForm),
            ),
            _NavItem(
              icon: Icons.local_shipping_outlined,
              label: 'Deliveries',
              onTap: () {},
            ),
            _NavItem(
              icon: Icons.settings_outlined,
              label: 'Settings',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 20),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final DashboardController controller;
  final int crossAxisCount;
  const _StatsGrid({required this.controller, required this.crossAxisCount});

  @override
  Widget build(BuildContext context) => Obx(
    () => GridView.count(
      crossAxisCount: crossAxisCount,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: [
        StatCard(
          label: 'Today',
          value: '${controller.todayCount}',
          accent: const Color(0xFFE8B84B),
        ),
        StatCard(
          label: 'Overdue',
          value: '${controller.overdueCount}',
          accent: const Color(0xFFF87171),
        ),
        StatCard(
          label: 'This Week',
          value: '${controller.weekCount}',
          accent: const Color(0xFF4EC97B),
        ),
        StatCard(
          label: 'In Progress',
          value: '${controller.inProgressCount}',
          accent: const Color(0xFF4A9EFF),
        ),
      ],
    ),
  );
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(
      text,
      style: const TextStyle(
        fontFamily: 'Cormorant',
        fontSize: 20,
        fontWeight: FontWeight.w300,
      ),
    ),
  );
}

class _TodayList extends StatelessWidget {
  final DashboardController controller;
  const _TodayList({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final items = controller.todayDeliveries;
      if (items.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Text(
            'No deliveries today.',
            style: TextStyle(color: Colors.black45),
          ),
        );
      }
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final item = items[i];
          return ListTile(
            leading: const Icon(Icons.local_shipping_outlined),
            title: Text(item.toString()),
            dense: true,
          );
        },
      );
    });
  }
}

class _RecentOrders extends StatelessWidget {
  final DashboardController controller;
  const _RecentOrders({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orders = controller.recentOrders;
      if (orders.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Text(
            'No recent orders.',
            style: TextStyle(color: Colors.black45),
          ),
        );
      }
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final order = orders[i];
          return ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: Text(order.toString()),
            dense: true,
          );
        },
      );
    });
  }
}
