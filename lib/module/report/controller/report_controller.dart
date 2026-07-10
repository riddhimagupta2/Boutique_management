import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/models/order_model.dart';
import '../../../core/services/firestore_service.dart';
import '../../../core/services/pdf_service.dart';

class ReportController extends GetxController {
  final FirestoreService _firestoreService = FirestoreService.instance;

  final RxList<OrderModel> allOrders = <OrderModel>[].obs;
  final RxList<OrderModel> filteredOrders = <OrderModel>[].obs;
  final RxBool isLoading = false.obs;

  // Filters
  final RxString selectedDateFilter = 'This Month'.obs; // Today, Last 7 Days, This Month, Custom
  final Rx<DateTimeRange?> customDateRange = Rx<DateTimeRange?>(null);

  // Computed Values
  final RxDouble totalRevenue = 0.0.obs;
  final RxDouble totalCollected = 0.0.obs;
  final RxDouble totalBalance = 0.0.obs;

  final RxInt totalOrdersCount = 0.obs;
  final RxInt deliveredCount = 0.obs;
  final RxInt pendingCount = 0.obs;
  final RxInt overdueCount = 0.obs;

  // Charts data structures
  final RxMap<String, double> revenueMonthlyMap = <String, double>{}.obs;
  final RxMap<String, int> workTypeAnalyticsMap = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Fetch orders stream
    fetchOrders();
  }

  void fetchOrders() {
    isLoading.value = true;
    _firestoreService.orders.orderBy('createdAt', descending: true).snapshots().listen((snapshot) {
      allOrders.value = snapshot.docs.map((doc) => OrderModel.fromDoc(doc)).toList();
      applyFilters();
      isLoading.value = false;
    }, onError: (err) {
      isLoading.value = false;
      Get.snackbar("Error", "Failed to fetch reports: $err");
    });
  }

  void setFilter(String filter) {
    selectedDateFilter.value = filter;
    customDateRange.value = null;
    applyFilters();
  }

  void setCustomDateRange(DateTimeRange range) {
    selectedDateFilter.value = 'Custom';
    customDateRange.value = range;
    applyFilters();
  }

  void applyFilters() {
    final now = DateTime.now();
    DateTime start;
    DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59);

    switch (selectedDateFilter.value) {
      case 'Today':
        start = DateTime(now.year, now.month, now.day);
        break;
      case 'Last 7 Days':
        start = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 7));
        break;
      case 'This Month':
        start = DateTime(now.year, now.month, 1);
        break;
      case 'Custom':
        if (customDateRange.value != null) {
          start = customDateRange.value!.start;
          end = DateTime(customDateRange.value!.end.year, customDateRange.value!.end.month, customDateRange.value!.end.day, 23, 59, 59);
        } else {
          start = DateTime(now.year, now.month, 1);
        }
        break;
      default:
        start = DateTime(now.year, now.month, 1);
    }

    filteredOrders.value = allOrders.where((order) {
      return order.createdAt.isAfter(start) && order.createdAt.isBefore(end);
    }).toList();

    calculateMetrics();
  }

  void calculateMetrics() {
    double rev = 0;
    double coll = 0;
    int del = 0;
    int pend = 0;
    int over = 0;

    final Map<String, double> tempMonthlyRev = {};
    final Map<String, int> tempWorkType = {};

    for (var order in filteredOrders) {
      rev += order.totalAmount;
      coll += order.advanceAmount;
      
      if (order.status == 'delivered') {
        del++;
      } else {
        pend++;
        if (order.isOverdue) {
          over++;
        }
      }

      // Group revenue by Month/Year (e.g. "Jul 2026")
      final monthName = DateFormat('MMM yyyy').format(order.createdAt);
      tempMonthlyRev[monthName] = (tempMonthlyRev[monthName] ?? 0.0) + order.totalAmount;

      // Group work types
      for (var item in order.items) {
        final key = item.workType.trim().capitalizeFirst ?? item.workType.trim();
        tempWorkType[key] = (tempWorkType[key] ?? 0) + item.quantity;
      }
    }

    totalRevenue.value = rev;
    totalCollected.value = coll;
    totalBalance.value = rev - coll;
    totalOrdersCount.value = filteredOrders.length;
    deliveredCount.value = del;
    pendingCount.value = pend;
    overdueCount.value = over;

    revenueMonthlyMap.value = tempMonthlyRev;
    workTypeAnalyticsMap.value = tempWorkType;
  }

  Future<void> exportPdfReport() async {
    try {
      isLoading.value = true;
      final pdfService = PdfService();
      await pdfService.generateReportPdf(
        orders: filteredOrders,
        filterTitle: selectedDateFilter.value,
        revenue: totalRevenue.value,
        collected: totalCollected.value,
        balance: totalBalance.value,
        counts: {
          'Total': totalOrdersCount.value,
          'Delivered': deliveredCount.value,
          'Pending': pendingCount.value,
          'Overdue': overdueCount.value,
        },
      );
    } catch (e) {
      Get.snackbar("Error", "PDF Export failed: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

class DateTimeRange {
  final DateTime start;
  final DateTime end;
  DateTimeRange({required this.start, required this.end});
}
