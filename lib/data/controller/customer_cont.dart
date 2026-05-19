import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/firestore_service.dart';
import '../models/Measurement_model.dart';
import '../models/customer_model.dart';

class CustomerController extends GetxController {
  final FirestoreService _db = Get.find();

  final customers = <CustomerModel>[].obs;
  final searchQuery = ''.obs;
  final isLoading = false.obs;

  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  final bustCtrl = TextEditingController();
  final waistCtrl = TextEditingController();
  final hipCtrl = TextEditingController();
  final lengthCtrl = TextEditingController();
  final sleeveCtrl = TextEditingController();
  final shoulderCtrl = TextEditingController();

  List<CustomerModel> get filtered => searchQuery.value.isEmpty
      ? customers.toList()
      : customers
            .where(
              (c) =>
                  c.name.toLowerCase().contains(searchQuery.value) ||
                  c.mobile.contains(searchQuery.value),
            )
            .toList();

  @override
  void onInit() {
    super.onInit();
    _db.customersCollection
        .orderBy('nameLower')
        .snapshots()
        .listen(
          (s) => customers.assignAll(
            s.docs.map((d) => CustomerModel.fromMap(d.id, d.data())),
          ),
        );
  }

  Future<void> saveCustomer([String? existingId]) async {
    if (nameCtrl.text.isEmpty || mobileCtrl.text.isEmpty) {
      Get.snackbar('Error', 'Name and mobile are required');
      return;
    }
    isLoading.value = true;
    final data = CustomerModel(
      id: existingId ?? '',
      name: nameCtrl.text.trim(),
      mobile: mobileCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      notes: notesCtrl.text.trim(),
      measurements: MeasurementModel(
        bust: bustCtrl.text,
        waist: waistCtrl.text,
        hip: hipCtrl.text,
        length: lengthCtrl.text,
        sleeveLength: sleeveCtrl.text,
        shoulder: shoulderCtrl.text,
      ),
      createdAt: DateTime.now(),
    );
    if (existingId != null) {
      await _db.customersCollection.doc(existingId).update(data.toMap());
    } else {
      await _db.customersCollection.add(data.toMap());
    }
    isLoading.value = false;
    clearForm();
    Get.back();
  }

  void populateForm(CustomerModel c) {
    nameCtrl.text = c.name;
    mobileCtrl.text = c.mobile;
    addressCtrl.text = c.address;
    notesCtrl.text = c.notes;
    bustCtrl.text = c.measurements.bust;
    waistCtrl.text = c.measurements.waist;
    hipCtrl.text = c.measurements.hip;
    lengthCtrl.text = c.measurements.length;
    sleeveCtrl.text = c.measurements.sleeveLength;
    shoulderCtrl.text = c.measurements.shoulder;
  }

  void clearForm() {
    for (final c in [
      nameCtrl,
      mobileCtrl,
      addressCtrl,
      notesCtrl,
      bustCtrl,
      waistCtrl,
      hipCtrl,
      lengthCtrl,
      sleeveCtrl,
      shoulderCtrl,
    ])
      c.clear();
  }

  @override
  void onClose() {
    for (final c in [
      nameCtrl,
      mobileCtrl,
      addressCtrl,
      notesCtrl,
      bustCtrl,
      waistCtrl,
      hipCtrl,
      lengthCtrl,
      sleeveCtrl,
      shoulderCtrl,
    ])
      c.dispose();
    super.onClose();
  }
}
