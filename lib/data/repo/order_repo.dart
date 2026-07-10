import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/models/order_model.dart';
import '../../core/models/payment_model.dart';
import '../../core/services/firestore_service.dart';

class OrderRepository {
  final _db = FirestoreService.instance;

  Stream<List<OrderModel>> watchAll() {
    return _db.orders
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  Stream<List<OrderModel>> watchOrdersByCustomer(String customerId) {
    return _db.orders
        .where('customerId', isEqualTo: customerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  Stream<OrderModel?> watchById(String id) {
    return _db.orders
        .doc(id)
        .snapshots()
        .map((d) => d.exists ? OrderModel.fromDoc(d) : null);
  }

  Stream<List<OrderModel>> watchTodayDeliveries() {
    final now = DateTime.now();

    final start = DateTime(now.year, now.month, now.day);

    final end = start.add(const Duration(days: 1));

    return _db.orders
        .where(
          'deliveryDate',
          isGreaterThanOrEqualTo: Timestamp.fromDate(start),
        )
        .where('deliveryDate', isLessThan: Timestamp.fromDate(end))
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  Stream<List<OrderModel>> watchUpcomingDeliveries() {
    final now = DateTime.now();

    final weekLater = now.add(const Duration(days: 7));

    return _db.orders
        .where('deliveryDate', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
        .where(
          'deliveryDate',
          isLessThanOrEqualTo: Timestamp.fromDate(weekLater),
        )
        .orderBy('deliveryDate')
        .snapshots()
        .map(
          (s) => s.docs
              .map((d) => OrderModel.fromDoc(d))
              .where((o) => o.status != 'delivered')
              .toList(),
        );
  }

  Stream<List<OrderModel>> watchOverdue() {
    final now = DateTime.now();

    return _db.orders
        .where('deliveryDate', isLessThan: Timestamp.fromDate(now))
        .orderBy('deliveryDate')
        .snapshots()
        .map(
          (s) => s.docs
              .map((d) => OrderModel.fromDoc(d))
              .where((o) => o.status != 'delivered')
              .toList(),
        );
  }

  Future<String> add(OrderModel order) async {
    final ref = await _db.orders.add(order.toMap());

    return ref.id;
  }

  Future<void> update(OrderModel order) {
    return _db.orders.doc(order.id).update(order.toMap());
  }

  Future<void> updateStatus(String id, String status) {
    return _db.orders.doc(id).update({'status': status});
  }

  Future<void> delete(String id) {
    return _db.orders.doc(id).delete();
  }

  Future<OrderModel?> getById(String id) async {
    final doc = await _db.orders.doc(id).get();

    return doc.exists ? OrderModel.fromDoc(doc) : null;
  }

  Future<List<OrderModel>> search(String q) async {
    final snap = await _db.orders.get();

    final query = q.toLowerCase();

    return snap.docs
        .map((d) => OrderModel.fromDoc(d))
        .where(
          (o) =>
              o.customerName.toLowerCase().contains(query) ||
              o.orderNumber.toLowerCase().contains(query) ||
              o.customerMobile.contains(query),
        )
        .toList();
  }

  Future<String> generateOrderNumber() async {
    final snap = await _db.orders.get();

    final count = snap.docs.length + 1;

    final now = DateTime.now();

    return 'ORD-${now.year}${now.month.toString().padLeft(2, '0')}-${count.toString().padLeft(4, '0')}';
  }

  Future<void> addPayment(PaymentModel payment) async {
    await _db.payments.add(payment.toMap());

    final doc = await _db.orders.doc(payment.orderId).get();

    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>;

      final current = data['advanceAmount'] ?? 0;

      await _db.orders.doc(payment.orderId).update({
        'advanceAmount': current + payment.amount,
      });
    }
  }

  Stream<List<PaymentModel>> watchPaymentsByOrder(String orderId) {
    return _db.payments
        .where('orderId', isEqualTo: orderId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => PaymentModel.fromDoc(d)).toList());
  }
}
