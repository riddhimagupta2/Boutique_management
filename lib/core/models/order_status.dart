enum OrderStatus {
  received,
  measurementTaken,
  cutting,
  stitching,
  embroidery,
  trial,
  readyForDelivery,
  delivered,
}

enum OrderPriority { normal, urgent }

extension OrderStatusX on OrderStatus {
  String get label => const {
    OrderStatus.received: 'Received',
    OrderStatus.measurementTaken: 'Measurement Taken',
    OrderStatus.cutting: 'Cutting',
    OrderStatus.stitching: 'Stitching',
    OrderStatus.embroidery: 'Embroidery',
    OrderStatus.trial: 'Trial',
    OrderStatus.readyForDelivery: 'Ready for Delivery',
    OrderStatus.delivered: 'Delivered',
  }[this]!;

  double get progressPercent =>
      OrderStatus.values.indexOf(this) / (OrderStatus.values.length - 1);
}