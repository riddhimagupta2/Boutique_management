import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/firestore_service.dart';

class DashboardRepository {
  final db = FirestoreService.instance;

  /// Total Customers
  Stream<int> totalCustomers() {
    return db.customers.snapshots().map((event) => event.docs.length);
  }

  /// Total Orders
  Stream<int> totalOrders() {
    return db.orders.snapshots().map((event) => event.docs.length);
  }

  /// Pending Orders
  Stream<int> pendingOrders() {
    return db.orders.snapshots().map(
      (event) => event.docs.where((e) => e['status'] == 'Pending').length,
    );
  }

  /// Today's Delivery
  Stream<int> todayDeliveries() {
    return db.orders.snapshots().map((event) {
      final today = DateTime.now();

      return event.docs.where((doc) {
        final Timestamp ts = doc['deliveryDate'];
        final date = ts.toDate();

        return date.year == today.year &&
            date.month == today.month &&
            date.day == today.day;
      }).length;
    });
  }

  /// Revenue
  Stream<double> revenue() {
    return db.payments.snapshots().map((event) {
      double total = 0;

      for (var doc in event.docs) {
        total += (doc['amount'] as num).toDouble();
      }

      return total;
    });
  }

  /// Recent Orders
  Stream<List<QueryDocumentSnapshot>> recentOrders() {
    return db.orders
        .orderBy("createdAt", descending: true)
        .limit(5)
        .snapshots()
        .map((event) => event.docs);
  }
}
