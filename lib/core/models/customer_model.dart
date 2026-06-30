import 'package:cloud_firestore/cloud_firestore.dart';

import 'Measurement_model.dart';

class CustomerModel {
  final String id;
  final String name;
  final String mobile;
  final String address;
  final String notes;
  final MeasurementsModel measurements;
  final DateTime createdAt;

  const CustomerModel({
    required this.id,
    required this.name,
    required this.mobile,
    this.address = '',
    this.notes = '',
    required this.measurements,
    required this.createdAt,
  });

  factory CustomerModel.fromMap(String id, Map<String, dynamic> m) =>
      CustomerModel(
        id: id,
        name: m['name'] ?? '',
        mobile: m['mobile'] ?? '',
        address: m['address'] ?? '',
        notes: m['notes'] ?? '',
        measurements: MeasurementsModel.fromMap(m['measurements'] ?? {}),
        createdAt: (m['createdAt'] as Timestamp).toDate(),
      );

  Map<String, dynamic> toMap() => {
    'name': name,
    'nameLower': name.toLowerCase(),
    'mobile': mobile,
    'address': address,
    'notes': notes,
    'measurements': measurements.toMap(),
    'createdAt': Timestamp.fromDate(createdAt),
  };
}