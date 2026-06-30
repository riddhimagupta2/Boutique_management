import 'package:cloud_firestore/cloud_firestore.dart';

class BoutiqueModel {
  final String uid;
  final String boutiqueName;
  final String ownerName;
  final String mobile;
  final String email;
  final String city;
  final String address;
  final DateTime createdAt;

  const BoutiqueModel({
    required this.uid,
    required this.boutiqueName,
    required this.ownerName,
    required this.mobile,
    required this.email,
    required this.city,
    this.address = '',
    required this.createdAt,
  });

  factory BoutiqueModel.fromMap(Map<String, dynamic> m) => BoutiqueModel(
    uid: m['uid'] ?? '',
    boutiqueName: m['boutiqueName'] ?? '',
    ownerName: m['ownerName'] ?? '',
    mobile: m['mobile'] ?? '',
    email: m['email'] ?? '',
    city: m['city'] ?? '',
    address: m['address'] ?? '',
    createdAt: (m['createdAt'] as Timestamp).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'boutiqueName': boutiqueName,
    'ownerName': ownerName,
    'mobile': mobile,
    'email': email,
    'city': city,
    'address': address,
    'createdAt': Timestamp.fromDate(createdAt),
  };
}
