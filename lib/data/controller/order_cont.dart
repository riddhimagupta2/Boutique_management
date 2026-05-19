import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../core/services/firestore_service.dart';
import '../models/order_item.dart';
import '../models/order_model.dart';

class OrderController extends GetxController {
  final FirestoreService _db = Get.find();
  final _uuid = const Uuid();

  final orders = <OrderModel>[].obs;
  final isLoading = false.obs;
  final selectedFilter = 'all'.obs;
  final searchQuery = ''.obs;

  List<OrderModel> get todayOrders =>
      orders.where((o) => o.isDueToday).toList();

  List<OrderModel> get overdueOrders =>
      orders.where((o) => o.isOverdue).toList();

  List<OrderModel> get filteredOrders {
    var list = orders.toList();
    if (searchQuery.value.isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      list = list
          .where(
            (o) =>
                o.customerName.toLowerCase().contains(q) ||
                o.orderNumber.toLowerCase().contains(q),
          )
          .toList();
    }
    switch (selectedFilter.value) {
      case 'today':
        return list.where((o) => o.isDueToday).toList();
      case 'urgent':
        return list.where((o) => o.priority == OrderPriority.urgent).toList();
      case 'delayed':
        return list.where((o) => o.isOverdue).toList();
      default:
        return list;
    }
  }

  @override
  void onInit() {
    super.onInit();
    _listenToOrders();
  }

  void _listenToOrders() {
    _db.ordersCollection.orderBy('deliveryDate').snapshots().listen((snap) {
      orders.assignAll(
        snap.docs.map((d) => OrderModel.fromMap(d.id, d.data())),
      );
    });
  }

  Future<void> createOrder({
    required String customerId,
    required String customerName,
    required String customerMobile,
    required DateTime deliveryDate,
    required OrderPriority priority,
    required double totalAmount,
    required double advanceAmount,
    required List<OrderItemModel> items,
    String remarks = '',
  }) async {
    isLoading.value = true;
    try {
      final docRef = _db.ordersCollection.doc();
      final orderNum = await _generateOrderNumber();
      final order = OrderModel(
        id: docRef.id,
        customerId: customerId,
        customerName: customerName,
        orderNumber: orderNum,
        bookingDate: DateTime.now(),
        deliveryDate: deliveryDate,
        priority: priority,
        status: OrderStatus.received,
        totalAmount: totalAmount,
        advanceAmount: advanceAmount,
        remarks: remarks,
        publicToken: _uuid.v4(),
        items: items,
        createdAt: DateTime.now(),
        customerMobile: customerMobile,
      );
      await docRef.set(order.toMap());

      for (final item in items) {
        await docRef.collection('orderItems').add(item.toMap());
      }
      Get.snackbar(
        'Success',
        'Order $orderNum created',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateStatus(String orderId, OrderStatus newStatus) async {
    await _db.ordersCollection.doc(orderId).update({
      'status': newStatus.name,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<String> _generateOrderNumber() async {
    final agg = await _db.ordersCollection.count().get();
    final count = (agg.count ?? 0) + 1;
    final seq = count.toString().padLeft(3, '0');
    final year = DateTime.now().year;
    return 'ORD-$year-$seq';
  }
}
