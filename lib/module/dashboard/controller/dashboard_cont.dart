import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../core/services/firestore_service.dart';

class DashboardController extends GetxController {
  final firestore = FirestoreService.instance;

  // loading
  RxBool loading = true.obs;

  // dashboard values
  RxInt todayDeliveries = 0.obs;
  RxInt pendingOrders = 0.obs;
  RxInt customers = 0.obs;
  RxInt thisWeekOrders = 0.obs;
  RxInt inProgress = 0.obs;
  RxDouble revenue = 0.0.obs;

  // recent orders
  RxList<QueryDocumentSnapshot> recentOrders = <QueryDocumentSnapshot>[].obs;
  RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  void loadDashboard() {
    loading.value = true;

    firestore.customers.snapshots().listen((event) {
      customers.value = event.docs.length;
    });

    firestore.orders.snapshots().listen((event) {
      final orders = event.docs;

      thisWeekOrders.value = orders.length;

      pendingOrders.value = orders.where((e) {
        return e['status'].toString().toLowerCase() == "pending";
      }).length;

      inProgress.value = orders.where((e) {
        return e['status'].toString().toLowerCase() == "in progress";
      }).length;

      todayDeliveries.value = orders.where((e) {
        Timestamp date = e['deliveryDate'];

        final orderDate = date.toDate();

        final today = DateTime.now();

        return orderDate.year == today.year &&
            orderDate.month == today.month &&
            orderDate.day == today.day;
      }).length;
    });

    firestore.payments.snapshots().listen((event) {
      double total = 0;

      for (var doc in event.docs) {
        total += (doc['amount'] as num).toDouble();
      }

      revenue.value = total;
    });

    firestore.orders
        .orderBy("createdAt", descending: true)
        .limit(5)
        .snapshots()
        .listen((event) {
          recentOrders.value = event.docs;

          loading.value = false;
        });
  }

  void changeTab(int index) {
    currentIndex.value = index;

    switch (index) {
      case 0:
        Get.offNamed('/dashboard');
        break;
      case 1:
        Get.offNamed('/orders');
        break;
      case 2:
        Get.offNamed('/customers');
        break;
      case 3:
        Get.offNamed('/profile');
        break;
    }
  }
}
