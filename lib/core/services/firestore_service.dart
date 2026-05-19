import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class FirestoreService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get customersCollection =>
      _db.collection('customers');

  CollectionReference<Map<String, dynamic>> get ordersCollection =>
      _db.collection('orders');

  CollectionReference<Map<String, dynamic>> get paymentsCollection =>
      _db.collection('payments');

  CollectionReference<Map<String, dynamic>> orderItems(String orderId) =>
      _db.collection('orders').doc(orderId).collection('orderItems');

  Future<DocumentSnapshot?> getOrderByToken(String token) async {
    final snap = await ordersCollection
        .where('publicToken', isEqualTo: token)
        .limit(1)
        .get();
    return snap.docs.isNotEmpty ? snap.docs.first : null;
  }

  Future<List<Map<String, dynamic>>> searchCustomers(String query) async {
    final snap = await customersCollection
        .where(
          'nameLower',
          isGreaterThanOrEqualTo: query.toLowerCase(),
          isLessThan: '${query.toLowerCase()}z',
        )
        .get();
    return snap.docs.map((d) => {...d.data(), 'id': d.id}).toList();
  }
}
