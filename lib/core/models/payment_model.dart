import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentModel {
  final String id;
  final String orderId;
  final String customerId;
  final String customerName;
  final double amount;
  final String method;   // cash / upi / card
  final String note;
  final DateTime date;

  PaymentModel({
    required this.id,
    required this.orderId,
    required this.customerId,
    required this.customerName,
    required this.amount,
    this.method = 'cash',
    this.note = '',
    required this.date,
  });

  factory PaymentModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return PaymentModel(
      id: doc.id,
      orderId: d['orderId'] ?? '',
      customerId: d['customerId'] ?? '',
      customerName: d['customerName'] ?? '',
      amount: (d['amount'] as num?)?.toDouble() ?? 0,
      method: d['method'] ?? 'cash',
      note: d['note'] ?? '',
      date: (d['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'orderId': orderId,
    'customerId': customerId,
    'customerName': customerName,
    'amount': amount,
    'method': method,
    'note': note,
    'date': date,
  };
}