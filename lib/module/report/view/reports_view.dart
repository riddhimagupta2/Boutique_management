import 'package:flutter/material.dart' hide DateTimeRange;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/utils/app_helpers.dart';
import '../controller/report_controller.dart';

class ReportsView extends GetView<ReportController> {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<ReportController>()) {
      Get.put(ReportController());
    }

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Boutique Reports',
          style: AppTextStyles.display(context).copyWith(fontSize: 20.sp),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.picture_as_pdf_outlined, size: 22.sp),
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
          padding: EdgeInsets.all(20.r),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDateFilters(context),
                SizedBox(height: 24.h),

                _buildRevenueCards(context),
                SizedBox(height: 20.h),

                _buildOrderMetricsGrid(context),

                if (controller.revenueMonthlyMap.isNotEmpty) ...[
                  _sectionLabel(context, 'REVENUE PERFORMANCE'),
                  SizedBox(height: 12.h),
                  _buildRevenueChart(context),
                  SizedBox(height: 28.h),
                ],

                if (controller.workTypeAnalyticsMap.isNotEmpty) ...[
                  _sectionLabel(context, 'WORK TYPE BREAKDOWN'),
                  SizedBox(height: 12.h),
                  _buildWorkTypePieChart(context),
                  SizedBox(height: 28.h),
                ],

                _sectionLabel(context, 'ORDERS IN THIS PERIOD'),
                SizedBox(height: 12.h),
                _buildPeriodOrdersList(context),

                SizedBox(height: 80.h),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _sectionLabel(BuildContext context, String label) => Text(
    label,
    style: AppTextStyles.caption(
      context,
    ).copyWith(fontSize: 10.sp, color: AppColors.textSecondary),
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
                    final isSelected =
                        controller.selectedDateFilter.value == filter;
                    return Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: ChoiceChip(
                        label: Text(
                          filter,
                          style: AppTextStyles.body(context).copyWith(
                            fontSize: 12.sp,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSelected
                                ? AppColors.primaryDark
                                : AppColors.textSecondary,
                          ),
                        ),
                        selected: isSelected,
                        onSelected: (val) {
                          if (val) controller.setFilter(filter);
                        },
                        selectedColor: AppColors.primaryLight,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.date_range_outlined, size: 22.sp),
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
            ),
          ],
        ),
        if (controller.selectedDateFilter.value == 'Custom' &&
            controller.customDateRange.value != null)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Text(
              'Range: ${Helpers.formatDate(controller.customDateRange.value!.start)} - ${Helpers.formatDate(controller.customDateRange.value!.end)}',
              style: AppTextStyles.bodyBold(
                context,
              ).copyWith(fontSize: 12.sp, color: AppColors.primaryDark),
            ),
          ),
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
            SizedBox(width: 12.w),
            _buildFinCard(
              'Collected',
              controller.totalCollected.value,
              AppColors.success,
              context,
            ),
          ],
        ),
        SizedBox(height: 12.h),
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

  Widget _buildFinCard(
    String title,
    double amount,
    Color color,
    BuildContext context,
  ) {
    final isDark = context.theme.brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.divider,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.01),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.caption(
                context,
              ).copyWith(fontSize: 9.sp, color: AppColors.textSecondary),
            ),
            SizedBox(height: 6.h),
            Text(
              Helpers.rupees(amount),
              style: AppTextStyles.heading(
                context,
              ).copyWith(fontSize: 18.sp, color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderMetricsGrid(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final items = [
      _MetricGridItem(
        'Total',
        controller.totalOrdersCount.value.toString(),
        isDark ? Colors.white : AppColors.textPrimary,
      ),
      _MetricGridItem(
        'Delivered',
        controller.deliveredCount.value.toString(),
        AppColors.success,
      ),
      _MetricGridItem(
        'Pending',
        controller.pendingCount.value.toString(),
        AppColors.warning,
      ),
      _MetricGridItem(
        'Overdue',
        controller.overdueCount.value.toString(),
        AppColors.error,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossCount = 4;
        final ratio = constraints.maxWidth > 600 ? 1.4 : 1.1;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossCount,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.h,
          childAspectRatio: ratio,
          children: items.map((item) {
            return Container(
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: item.color.withOpacity(0.15)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.value,
                    style: AppTextStyles.heading(
                      context,
                    ).copyWith(fontSize: 22.sp, color: item.color),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    item.label,
                    style: AppTextStyles.caption(
                      context,
                    ).copyWith(fontSize: 10.sp, color: AppColors.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildRevenueChart(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final data = controller.revenueMonthlyMap.entries.toList();

    List<FlSpot> spots = [];
    for (int i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i].value));
    }

    return Container(
      height: 200.h,
      padding: EdgeInsets.fromLTRB(10.w, 20.h, 20.w, 10.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.divider,
        ),
      ),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  int idx = value.toInt();
                  if (idx >= 0 && idx < data.length) {
                    String title = data[idx].key.split(' ').first;
                    return Text(
                      title,
                      style: AppTextStyles.body(context).copyWith(
                        fontSize: 9.sp,
                        color: AppColors.textSecondary,
                      ),
                    );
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
                    style: AppTextStyles.body(
                      context,
                    ).copyWith(fontSize: 8.sp, color: AppColors.textSecondary),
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

    data.sort((a, b) => b.value.compareTo(a.value));
    final topData = data.take(5).toList();

    final List<Color> colors = [
      AppColors.primary,
      AppColors.success,
      AppColors.warning,
      AppColors.info,
      AppColors.progress,
    ];

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.divider,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 140.h,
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
                      titleStyle: AppTextStyles.bodyBold(
                        context,
                      ).copyWith(fontSize: 11.sp, color: Colors.white),
                    );
                  }),
                ),
              ),
            ),
          ),
          SizedBox(width: 20.w),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(topData.length, (i) {
                final item = topData[i];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.0.h),
                  child: Row(
                    children: [
                      Container(
                        width: 10.w,
                        height: 10.h,
                        decoration: BoxDecoration(
                          color: colors[i % colors.length],
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          item.key,
                          style: AppTextStyles.bodyMedium(
                            context,
                          ).copyWith(fontSize: 11.sp),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${item.value} qty',
                        style: AppTextStyles.body(context).copyWith(
                          fontSize: 11.sp,
                          color: AppColors.textSecondary,
                        ),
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
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: Text(
            'No orders found for this selection.',
            style: AppTextStyles.body(
              context,
            ).copyWith(color: AppColors.textSecondary, fontSize: 13.sp),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orders.length > 5 ? 5 : orders.length,
      separatorBuilder: (_, __) => SizedBox(height: 8.h),
      itemBuilder: (context, i) {
        final order = orders[i];
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.divider,
            ),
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
                        style: AppTextStyles.bodyBold(context).copyWith(
                          fontSize: 13.sp,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        order.customerName,
                        style: AppTextStyles.body(context).copyWith(
                          fontSize: 12.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  Helpers.rupees(order.totalAmount),
                  style: AppTextStyles.bodyBold(context).copyWith(
                    fontSize: 13.sp,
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
