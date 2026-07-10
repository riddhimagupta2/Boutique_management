import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String ownerId;
  final String title;
  final String body;
  final String type; // e.g., 'delivery_reminder', 'payment_pending', 'order_ready'
  final String? referenceId; // orderId or customerId
  final bool isRead;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.body,
    required this.type,
    this.referenceId,
    this.isRead = false,
    required this.createdAt,
  });

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'] ?? '',
      ownerId: map['ownerId'] ?? '',
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      type: map['type'] ?? '',
      referenceId: map['referenceId'],
      isRead: map['isRead'] ?? false,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'ownerId': ownerId,
    'title': title,
    'body': body,
    'type': type,
    'referenceId': referenceId,
    'isRead': isRead,
    'createdAt': createdAt,
  };
}
