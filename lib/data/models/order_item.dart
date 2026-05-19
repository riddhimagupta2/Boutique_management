import 'order_model.dart';

enum WorkType { stitching, embroidery, alteration, fallPico, customDesign }

class OrderItemModel {
  final String id;
  final String itemName;
  final WorkType workType;
  final OrderStatus status;
  final String notes;

  const OrderItemModel({
    this.id = '',
    required this.itemName,
    required this.workType,
    this.status = OrderStatus.received,
    this.notes = '',
  });

  factory OrderItemModel.fromMap(String id, Map<String, dynamic> m) =>
      OrderItemModel(
        id: id,
        itemName: m['itemName'] ?? '',
        workType: WorkType.values.byName(m['workType'] ?? 'stitching'),
        status: OrderStatus.values.byName(m['status'] ?? 'received'),
        notes: m['notes'] ?? '',
      );

  Map<String, dynamic> toMap() => {
    'itemName': itemName,
    'workType': workType.name,
    'status': status.name,
    'notes': notes,
  };

  String get workTypeLabel => const {
    WorkType.stitching: 'Stitching',
    WorkType.embroidery: 'Embroidery',
    WorkType.alteration: 'Alteration',
    WorkType.fallPico: 'Fall / Pico',
    WorkType.customDesign: 'Custom Design',
  }[workType]!;
}
