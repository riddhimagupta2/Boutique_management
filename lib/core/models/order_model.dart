import 'package:cloud_firestore/cloud_firestore.dart';

import 'oder_status.dart';
import 'order_item.dart';

class OrderModel {
  final String id;
  final String orderNumber;
  final String boutiqueId;
  final String customerId;
  final String customerName;
  final String customerMobile;
  final DateTime bookingDate;
  final DateTime deliveryDate;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final OrderPriority priority;
  final OrderStatus status;
  final double totalAmount;
  final double advanceAmount;
  final String remarks;
  final String publicToken;
  final List<OrderItemModel> items;

  double get balanceAmount => totalAmount - advanceAmount;
  bool get isPaid => balanceAmount <= 0;
  bool get isOverdue =>
      DateTime.now().isAfter(deliveryDate) && status != OrderStatus.delivered;
  bool get isDueToday => _isSameDay(deliveryDate, DateTime.now());
  String get statusLabel => status.label;
  double get progressPercent => status.progressPercent;

  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.boutiqueId,
    required this.customerId,
    required this.customerName,
    required this.customerMobile,
    required this.bookingDate,
    required this.deliveryDate,
    required this.createdAt,
    this.updatedAt,
    required this.priority,
    required this.status,
    required this.totalAmount,
    required this.advanceAmount,
    this.remarks = '',
    required this.publicToken,
    this.items = const [],
  });

  factory OrderModel.fromMap(String id, Map<String, dynamic> m) {
    final raw = m['updatedAt'];
    return OrderModel(
      id: id,
      orderNumber: m['orderNumber'] ?? '',
      boutiqueId: m['boutiqueId'] ?? '',
      customerId: m['customerId'] ?? '',
      customerName: m['customerName'] ?? '',
      customerMobile: m['customerMobile'] ?? '',
      bookingDate: (m['bookingDate'] as Timestamp).toDate(),
      deliveryDate: (m['deliveryDate'] as Timestamp).toDate(),
      createdAt: (m['createdAt'] as Timestamp).toDate(),
      updatedAt: raw != null ? (raw as Timestamp).toDate() : null,
      priority: OrderPriority.values.byName(m['priority'] ?? 'normal'),
      status: OrderStatus.values.byName(m['status'] ?? 'received'),
      totalAmount: (m['totalAmount'] ?? 0).toDouble(),
      advanceAmount: (m['advanceAmount'] ?? 0).toDouble(),
      remarks: m['remarks'] ?? '',
      publicToken: m['publicToken'] ?? '',
      items: const [],
    );
  }

  Map<String, dynamic> toMap() => {
    'orderNumber': orderNumber,
    'boutiqueId': boutiqueId,
    'customerId': customerId,
    'customerName': customerName,
    'customerMobile': customerMobile,
    'bookingDate': Timestamp.fromDate(bookingDate),
    'deliveryDate': Timestamp.fromDate(deliveryDate),
    'createdAt': Timestamp.fromDate(createdAt),
    'priority': priority.name,
    'status': status.name,
    'totalAmount': totalAmount,
    'advanceAmount': advanceAmount,
    'remarks': remarks,
    'publicToken': publicToken,
  };

  OrderModel copyWith({
    OrderStatus? status,
    OrderPriority? priority,
    double? totalAmount,
    double? advanceAmount,
    DateTime? deliveryDate,
    String? remarks,
    List<OrderItemModel>? items,
  }) => OrderModel(
    id: id,
    orderNumber: orderNumber,
    boutiqueId: boutiqueId,
    customerId: customerId,
    customerName: customerName,
    customerMobile: customerMobile,
    bookingDate: bookingDate,
    deliveryDate: deliveryDate ?? this.deliveryDate,
    createdAt: createdAt,
    updatedAt: DateTime.now(),
    priority: priority ?? this.priority,
    status: status ?? this.status,
    totalAmount: totalAmount ?? this.totalAmount,
    advanceAmount: advanceAmount ?? this.advanceAmount,
    remarks: remarks ?? this.remarks,
    publicToken: publicToken,
    items: items ?? this.items,
  );

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}