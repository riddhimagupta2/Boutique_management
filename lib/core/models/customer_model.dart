import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerModel {
  final String id;
  final String name;
  final String mobile;
  final String address;
  final String notes;
  final DateTime createdAt;

  // Measurements
  final Map<String, dynamic> measurements;

  CustomerModel({
    required this.id,
    required this.name,
    required this.mobile,
    this.address = '',
    this.notes = '',
    required this.createdAt,
    this.measurements = const {},
  });

  factory CustomerModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return CustomerModel(
      id: doc.id,
      name: d['name'] ?? '',
      mobile: d['mobile'] ?? '',
      address: d['address'] ?? '',
      notes: d['notes'] ?? '',
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      measurements: d['measurements'] ?? {},
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'mobile': mobile,
    'address': address,
    'notes': notes,
    'createdAt': createdAt,
    'measurements': measurements,
  };

  CustomerModel copyWith({
    String? id,
    String? name,
    String? mobile,
    String? address,
    String? notes,
    Map<String, dynamic>? measurements,
  }) {
    return CustomerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      mobile: mobile ?? this.mobile,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      measurements: measurements ?? this.measurements,
    );
  }
}