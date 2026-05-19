import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentModel {
  final String id;
  final String orderId;
  final String customerId;
  final double amountPaid;
  final String paymentMode;
  final DateTime paidAt;
  final String note;

  const PaymentModel({
    required this.id,
    required this.orderId,
    required this.customerId,
    required this.amountPaid,
    required this.paymentMode,
    required this.paidAt,
    this.note = '',
  });

  factory PaymentModel.fromMap(String id, Map<String, dynamic> data) {
    return PaymentModel(
      id: id,
      orderId: data['orderId'] ?? '',
      customerId: data['customerId'] ?? '',
      amountPaid: (data['amountPaid'] ?? 0).toDouble(),
      paymentMode: data['paymentMode'] ?? 'Cash',
      paidAt: (data['paidAt'] as Timestamp).toDate(),
      note: data['note'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'amountPaid': amountPaid,
      'paymentMode': paymentMode,
      'paidAt': Timestamp.fromDate(paidAt),
      'note': note,
    };
  }
}
