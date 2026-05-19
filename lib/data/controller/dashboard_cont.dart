import 'package:get/get.dart';
import '../../core/services/firestore_service.dart';
import '../models/order_model.dart';

class DashboardController extends GetxController {
  final FirestoreService _db = Get.find();

  final orders = <OrderModel>[].obs;
  final isLoading = true.obs;

  int get todayCount => orders.where((o) => o.isDueToday).length;
  int get overdueCount => orders.where((o) => o.isOverdue).length;
  int get inProgressCount =>
      orders.where((o) => o.status != OrderStatus.delivered).length;

  int get weekCount {
    final now = DateTime.now();
    final endOfWeek = now.add(const Duration(days: 7));
    return orders
        .where(
          (o) =>
              o.deliveryDate.isAfter(now) &&
              o.deliveryDate.isBefore(endOfWeek) &&
              o.status != OrderStatus.delivered,
        )
        .length;
  }

  double get totalBalance => orders
      .where((o) => o.status != OrderStatus.delivered)
      .fold(0.0, (sum, o) => sum + o.balanceAmount);

  List<OrderModel> get todayDeliveries =>
      orders.where((o) => o.isDueToday).toList();

  List<OrderModel> get recentOrders => orders.take(10).toList();

  @override
  void onInit() {
    super.onInit();
    _db.ordersCollection
        .where('status', isNotEqualTo: 'delivered')
        .orderBy('deliveryDate')
        .snapshots()
        .listen((snap) {
          orders.assignAll(
            snap.docs.map((d) => OrderModel.fromMap(d.id, d.data())),
          );
          isLoading.value = false;
        });
  }
}
