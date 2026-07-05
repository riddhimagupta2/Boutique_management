import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/models/customer_model.dart';
import '../../core/services/firestore_service.dart';

class CustomerRepository {
  final _db = FirestoreService.instance;

  Stream<List<CustomerModel>> watchAll() => _db.customers
      .orderBy('name')
      .snapshots()
      .map((s) => s.docs.map((d) => CustomerModel.fromDoc(d)).toList());

  Future<CustomerModel?> getById(String id) async {
    final doc = await _db.customers.doc(id).get();
    return doc.exists ? CustomerModel.fromDoc(doc) : null;
  }

  Future<String> add(CustomerModel c) async {
    final ref = await _db.customers.add(c.toMap());
    return ref.id;
  }

  Future<void> update(CustomerModel c) => _db.customers.doc(c.id).update(c.toMap());
  Future<void> delete(String id) => _db.customers.doc(id).delete();

  Stream<List<QueryDocumentSnapshot>> orderHistory(String customerId) => _db.orders
      .where('customerId', isEqualTo: customerId)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => s.docs);
}