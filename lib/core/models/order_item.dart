class OrderItemModel {
  final String id;
  final String itemName;    // e.g. Suit, Blouse, Saree
  final String workType;    // e.g. Stitching, Embroidery, Fall/Pico
  final String status;      // per-item status
  final String notes;
  final double price;

  OrderItemModel({
    required this.id,
    required this.itemName,
    required this.workType,
    this.status = 'received',
    this.notes = '',
    this.price = 0,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> d) {
    return OrderItemModel(
      id: d['id'] ?? '',
      itemName: d['itemName'] ?? '',
      workType: d['workType'] ?? '',
      status: d['status'] ?? 'received',
      notes: d['notes'] ?? '',
      price: (d['price'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'itemName': itemName,
    'workType': workType,
    'status': status,
    'notes': notes,
    'price': price,
  };

  OrderItemModel copyWith({
    String? itemName,
    String? workType,
    String? status,
    String? notes,
    double? price,
  }) {
    return OrderItemModel(
      id: id,
      itemName: itemName ?? this.itemName,
      workType: workType ?? this.workType,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      price: price ?? this.price,
    );
  }
}

// All supported work types
const List<String> kWorkTypes = [
  'Stitching',
  'Embroidery',
  'Alteration',
  'Fall/Pico',
  'Custom Designing',
  'Lining',
  'Buttons/Hooks',
];

// Order workflow stages
const List<String> kOrderStatuses = [
  'received',
  'measurementTaken',
  'cutting',
  'stitching',
  'embroidery',
  'trial',
  'readyForDelivery',
  'delivered',
];

const Map<String, String> kStatusLabels = {
  'received': 'Received',
  'measurementTaken': 'Measurement',
  'cutting': 'Cutting',
  'stitching': 'Stitching',
  'embroidery': 'Embroidery',
  'trial': 'Trial',
  'readyForDelivery': 'Ready',
  'delivered': 'Delivered',
};