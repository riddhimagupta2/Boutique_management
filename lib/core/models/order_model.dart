import 'package:cloud_firestore/cloud_firestore.dart';
import 'order_item.dart';


class OrderModel {
  final String id;
  final String orderNumber;
  final String customerId;
  final String customerName;
  final String customerMobile;
  final DateTime bookingDate;
  final DateTime deliveryDate;
  final String priority;
  final String status;
  final double totalAmount;
  final double advanceAmount;
  final String remarks;
  final List<OrderItemModel> items;
  final DateTime createdAt;

  double get balanceAmount => totalAmount - advanceAmount;

  bool get isDelivered => status == 'delivered';

  bool get isOverdue =>
      !isDelivered && deliveryDate.isBefore(DateTime.now());

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.customerId,
    required this.customerName,
    required this.customerMobile,
    required this.bookingDate,
    required this.deliveryDate,
    this.priority = 'normal',
    this.status = 'received',
    this.totalAmount = 0,
    this.advanceAmount = 0,
    this.remarks = '',
    this.items = const [],
    required this.createdAt,
  });

  factory OrderModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;

    return OrderModel(
      id: doc.id,
      orderNumber: d['orderNumber'] ?? '',
      customerId: d['customerId'] ?? '',
      customerName: d['customerName'] ?? '',
      customerMobile: d['customerMobile'] ?? '',
      bookingDate:
      (d['bookingDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      deliveryDate:
      (d['deliveryDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      priority: d['priority'] ?? 'normal',
      status: d['status'] ?? 'received',
      totalAmount: (d['totalAmount'] as num?)?.toDouble() ?? 0,
      advanceAmount: (d['advanceAmount'] as num?)?.toDouble() ?? 0,
      remarks: d['remarks'] ?? '',
      items: (d['items'] as List<dynamic>? ?? [])
          .map((e) => OrderItemModel.fromMap(e as Map<String, dynamic>))
          .toList(),
      createdAt:
      (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'orderNumber': orderNumber,
    'customerId': customerId,
    'customerName': customerName,
    'customerMobile': customerMobile,
    'bookingDate': bookingDate,
    'deliveryDate': deliveryDate,
    'priority': priority,
    'status': status,
    'totalAmount': totalAmount,
    'advanceAmount': advanceAmount,
    'remarks': remarks,
    'items': items.map((e) => e.toMap()).toList(),
    'createdAt': createdAt,
  };

  // ---------------- COPY WITH ----------------

  OrderModel copyWith({
    String? id,
    String? orderNumber,
    String? customerId,
    String? customerName,
    String? customerMobile,
    DateTime? bookingDate,
    DateTime? deliveryDate,
    String? priority,
    String? status,
    double? totalAmount,
    double? advanceAmount,
    String? remarks,
    List<OrderItemModel>? items,
    DateTime? createdAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerMobile: customerMobile ?? this.customerMobile,
      bookingDate: bookingDate ?? this.bookingDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      advanceAmount: advanceAmount ?? this.advanceAmount,
      remarks: remarks ?? this.remarks,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

const Map<String, String> kPriorityLabels = {
  'low': 'Low',
  'normal': 'Normal',
  'urgent': 'Urgent',
};