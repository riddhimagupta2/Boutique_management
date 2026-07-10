import 'package:flutter/material.dart' hide DateTimeRange;
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../config/theme/app_size.dart';
import '../../../core/utils/app_helpers.dart';
import '../controller/report_controller.dart';

class ReportsView extends GetView<ReportController> {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Put controller in case it hasn't been instantiated yet (precaution)
    if (!Get.isRegistered<ReportController>()) {
      Get.put(ReportController());
    }

    final isDark = context.theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Boutique Reports'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: controller.exportPdfReport,
            tooltip: 'Export PDF Report',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.allOrders.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Date Filters Row ──────────────────────────────────────────
              _buildDateFilters(context),
              const SizedBox(height: 24),

              // ── Revenue Summary Row ─────────────────────────────────────────
              _buildRevenueCards(context),
              const SizedBox(height: 20),

              // ── Order Summary Metrics ──────────────────────────────────────
              _buildOrderMetricsGrid(context),
              const SizedBox(height: 28),

              // ── Revenue Graph ──────────────────────────────────────────────
              if (controller.revenueMonthlyMap.isNotEmpty) ...[
                _sectionLabel('REVENUE PERFORMANCE'),
                const SizedBox(height: 12),
                _buildRevenueChart(context),
                const SizedBox(height: 28),
              ],

              // ── Work Type Analytics ─────────────────────────────────────────
              if (controller.workTypeAnalyticsMap.isNotEmpty) ...[
                _sectionLabel('WORK TYPE BREAKDOWN'),
                const SizedBox(height: 12),
                _buildWorkTypePieChart(context),
                const SizedBox(height: 28),
              ],

              // ── Order List for Selected Range ──────────────────────────────
              _sectionLabel('ORDERS IN THIS PERIOD'),
              const SizedBox(height: 12),
              _buildPeriodOrdersList(context),

              const SizedBox(height: 80),
            ],
          ),
        );
      }),
    );
  }

  Widget _sectionLabel(String label) => Text(
        label,
        style: GoogleFonts.montserrat(
          fontSize: 10,
          letterSpacing: 2,
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      );

  Widget _buildDateFilters(BuildContext context) {
    final filters = ['Today', 'Last 7 Days', 'This Month'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: filters.map((filter) {
                    final isSelected = controller.selectedDateFilter.value == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (val) {
                          if (val) controller.setFilter(filter);
                        },
                        selectedColor: AppColors.primaryLight,
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? AppColors.primaryDark : AppColors.textSecondary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.date_range_outlined),
              color: AppColors.primary,
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2025),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  builder: (context, child) {
                    return Theme(
                      data: context.theme.copyWith(
                        colorScheme: context.theme.colorScheme.copyWith(
                          primary: AppColors.primary,
                          onPrimary: Colors.black,
                        ),
                      ),
                      child: child!,
                    );
                  },
                );
                if (picked != null) {
                  controller.setCustomDateRange(
                    DateTimeRange(start: picked.start, end: picked.end),
                  );
                }
              },
            )
          ],
        ),
        if (controller.selectedDateFilter.value == 'Custom' && controller.customDateRange.value != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              'Range: ${Helpers.formatDate(controller.customDateRange.value!.start)} - ${Helpers.formatDate(controller.customDateRange.value!.end)}',
              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.primaryDark, fontWeight: FontWeight.w600),
            ),
          )
      ],
    );
  }

  Widget _buildRevenueCards(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildFinCard(
              'Total Booked',
              controller.totalRevenue.value,
              AppColors.primaryDark,
              context,
            ),
            const SizedBox(width: 12),
            _buildFinCard(
              'Collected',
              controller.totalCollected.value,
              AppColors.success,
              context,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildFinCard(
              'Outstanding Balance',
              controller.totalBalance.value,
              AppColors.warning,
              context,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFinCard(String title, double amount, Color color, BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.01),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.montserrat(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              Helpers.rupees(amount),
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderMetricsGrid(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final items = [
      _MetricGridItem('Total', controller.totalOrdersCount.value.toString(), isDark ? Colors.white : AppColors.textPrimary),
      _MetricGridItem('Delivered', controller.deliveredCount.value.toString(), AppColors.success),
      _MetricGridItem('Pending', controller.pendingCount.value.toString(), AppColors.warning),
      _MetricGridItem('Overdue', controller.overdueCount.value.toString(), AppColors.error),
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.1,
      children: items.map((item) {
        return Container(
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: item.color.withOpacity(0.15)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.value,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: item.color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.label,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRevenueChart(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final data = controller.revenueMonthlyMap.entries.toList();

    // Map data entries to chart points
    List<FlSpot> spots = [];
    for (int i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i].value));
    }

    return Container(
      height: 200,
      padding: const EdgeInsets.fromLTRB(10, 20, 20, 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
      ),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  int idx = value.toInt();
                  if (idx >= 0 && idx < data.length) {
                    // Show short month name
                    String title = data[idx].key.split(' ').first;
                    return Text(title, style: GoogleFonts.poppins(fontSize: 9, color: AppColors.textSecondary));
                  }
                  return const Text('');
                },
                reservedSize: 22,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    Helpers.formatCompactCurrency(value),
                    style: GoogleFonts.poppins(fontSize: 8, color: AppColors.textSecondary),
                  );
                },
                reservedSize: 32,
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.primary,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primary.withOpacity(0.12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkTypePieChart(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final data = controller.workTypeAnalyticsMap.entries.toList();
    
    // Sort and take top 5
    data.sort((a, b) => b.value.compareTo(a.value));
    final topData = data.take(5).toList();

    final List<Color> colors = [
      AppColors.primary,
      AppColors.success,
      AppColors.warning,
      AppColors.info,
      AppColors.accent,
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 140,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 30,
                  sections: List.generate(topData.length, (i) {
                    final item = topData[i];
                    return PieChartSectionData(
                      color: colors[i % colors.length],
                      value: item.value.toDouble(),
                      title: '${item.value}',
                      radius: 35,
                      titleStyle: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(topData.length, (i) {
                final item = topData[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: colors[i % colors.length],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.key,
                          style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${item.value} qty',
                        style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodOrdersList(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final orders = controller.filteredOrders;

    if (orders.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Text(
            'No orders found for this selection.',
            style: GoogleFonts.poppins(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orders.length > 5 ? 5 : orders.length, // Show up to 5 recent orders
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final order = orders[i];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.divider),
          ),
          child: InkWell(
            onTap: () => Get.toNamed('/order-detail', arguments: order.id),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.orderNumber,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        order.customerName,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  Helpers.rupees(order.totalAmount),
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MetricGridItem {
  final String label;
  final String value;
  final Color color;
  _MetricGridItem(this.label, this.value, this.color);
}
