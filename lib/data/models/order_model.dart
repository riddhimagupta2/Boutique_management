import 'package:cloud_firestore/cloud_firestore.dart';

import 'order_item.dart';

enum OrderStatus {
  received,
  measurementTaken,
  cutting,
  stitching,
  embroidery,
  trial,
  readyForDelivery,
  delivered,
  inProgress,
  completed,
}

enum OrderPriority { normal, urgent }

class OrderModel {
  final String id;
  final String customerId;
  final String customerName;
  final String customerMobile;
  final String orderNumber;
  final DateTime bookingDate;
  final DateTime deliveryDate;
  final OrderPriority priority;
  final OrderStatus status;
  final double totalAmount;
  final double advanceAmount;
  final String remarks;
  final String publicToken;
  final List<OrderItemModel> items;
  final DateTime createdAt;

  double get balanceAmount => totalAmount - advanceAmount;

  bool get isOverdue =>
      DateTime.now().isAfter(deliveryDate) && status != OrderStatus.delivered;

  bool get isDueToday => _isSameDay(deliveryDate, DateTime.now());

  const OrderModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerMobile,
    required this.orderNumber,
    required this.bookingDate,
    required this.deliveryDate,
    required this.priority,
    required this.status,
    required this.totalAmount,
    required this.advanceAmount,
    this.remarks = '',
    required this.publicToken,
    required this.items,
    required this.createdAt,
  });

  factory OrderModel.fromMap(String id, Map<String, dynamic> map) {
    return OrderModel(
      id: id,
      customerId: map['customerId'] ?? '',
      customerName: map['customerName'] ?? '',
      customerMobile: map['customerMobile'] ?? '',
      orderNumber: map['orderNumber'] ?? '',
      bookingDate: (map['bookingDate'] as Timestamp).toDate(),
      deliveryDate: (map['deliveryDate'] as Timestamp).toDate(),
      priority: OrderPriority.values.byName(map['priority'] ?? 'normal'),
      status: OrderStatus.values.byName(map['status'] ?? 'received'),
      totalAmount: (map['totalAmount'] ?? 0).toDouble(),
      advanceAmount: (map['advanceAmount'] ?? 0).toDouble(),
      remarks: map['remarks'] ?? '',
      publicToken: map['publicToken'] ?? '',
      items: [],

      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'customerId': customerId,
    'customerName': customerName,
    'customerMobile': customerMobile,
    'orderNumber': orderNumber,
    'bookingDate': Timestamp.fromDate(bookingDate),
    'deliveryDate': Timestamp.fromDate(deliveryDate),
    'priority': priority.name,
    'status': status.name,
    'totalAmount': totalAmount,
    'advanceAmount': advanceAmount,
    'remarks': remarks,
    'publicToken': publicToken,
    'createdAt': Timestamp.fromDate(createdAt),
  };

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
