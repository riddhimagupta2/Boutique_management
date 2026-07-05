import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/firestore_service.dart';

class DashboardRepository {
  final db = FirestoreService.instance;

  Stream<int> totalCustomers() {
    return db.customers.snapshots().map((event) => event.docs.length);
  }

  Stream<int> totalOrders() {
    return db.orders.snapshots().map((event) => event.docs.length);
  }

  Stream<int> pendingOrders() {
    return db.orders.snapshots().map(
      (event) => event.docs.where((e) => e['status'] == 'Pending').length,
    );
  }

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

  Stream<double> revenue() {
    return db.payments.snapshots().map((event) {
      double total = 0;

      for (var doc in event.docs) {
        total += (doc['amount'] as num).toDouble();
      }

      return total;
    });
  }

  Stream<List<QueryDocumentSnapshot>> recentOrders() {
    return db.orders
        .orderBy("createdAt", descending: true)
        .limit(5)
        .snapshots()
        .map((event) => event.docs);
  }
}
