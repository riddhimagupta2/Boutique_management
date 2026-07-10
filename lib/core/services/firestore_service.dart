import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._() {
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }

  static final instance = FirestoreService._();

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  CollectionReference get users =>
      firestore.collection("users");

  CollectionReference get customers =>
      firestore.collection("customers");

  CollectionReference get orders =>
      firestore.collection("orders");

  CollectionReference get payments =>
      firestore.collection("payments");

  CollectionReference get workTypes =>
      firestore.collection("work_types");
}