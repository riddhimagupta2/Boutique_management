import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String boutiqueName;
  final String ownerName;
  final String email;
  final String phone;
  final String city;
  final String address;
  final String? gst;
  final String role;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.boutiqueName,
    required this.ownerName,
    required this.email,
    required this.phone,
    required this.city,
    required this.address,
    this.gst,
    this.role = 'admin',
    required this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      boutiqueName: map['boutiqueName'] ?? '',
      ownerName: map['ownerName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      city: map['city'] ?? '',
      address: map['address'] ?? '',
      gst: map['gst'],
      role: map['role'] ?? 'admin',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'boutiqueName': boutiqueName,
    'ownerName': ownerName,
    'email': email,
    'phone': phone,
    'city': city,
    'address': address,
    'gst': gst,
    'role': role,
    'createdAt': createdAt,
  };
}
