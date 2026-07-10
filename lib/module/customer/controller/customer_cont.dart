import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/models/customer_model.dart';
import '../../../data/repo/customer_repo.dart';

class CustomerController extends GetxController {
  final _repo = CustomerRepository();

  // Form controllers
  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final notesCtrl = TextEditingController();
  final searchCtrl = TextEditingController();

  // Measurement fields
  final chestCtrl = TextEditingController();
  final waistCtrl = TextEditingController();
  final hipCtrl = TextEditingController();
  final lengthCtrl = TextEditingController();
  final shoulderCtrl = TextEditingController();
  final sleeveCtrl = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final RxList<CustomerModel> customers = <CustomerModel>[].obs;
  final RxList<CustomerModel> filtered = <CustomerModel>[].obs;
  final RxBool loading = false.obs;
  final RxBool isEditing = false.obs;
  String? _editId;

  final RxBool initialLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _repo.watchAll().listen((list) {
      customers.assignAll(list);
      _applySearch();
      initialLoading.value = false;
    }, onError: (_) {
      initialLoading.value = false;
    });
    searchCtrl.addListener(_applySearch);
  }

  void _applySearch() {
    final q = searchCtrl.text.toLowerCase();
    if (q.isEmpty) {
      filtered.assignAll(customers);
    } else {
      filtered.assignAll(
        customers.where((c) {
          return c.name.toLowerCase().contains(q) || c.mobile.contains(q);
        }).toList(),
      );
    }
  }

  void startAdd() {
    isEditing.value = false;
    _editId = null;
    _clearForm();
    Get.toNamed('/customer-form');
  }

  void startEdit(CustomerModel c) {
    isEditing.value = true;
    _editId = c.id;
    nameCtrl.text = c.name;
    mobileCtrl.text = c.mobile;
    addressCtrl.text = c.address;
    notesCtrl.text = c.notes;
    // measurements
    final m = c.measurements;
    chestCtrl.text = m['chest']?.toString() ?? '';
    waistCtrl.text = m['waist']?.toString() ?? '';
    hipCtrl.text = m['hip']?.toString() ?? '';
    lengthCtrl.text = m['length']?.toString() ?? '';
    shoulderCtrl.text = m['shoulder']?.toString() ?? '';
    sleeveCtrl.text = m['sleeve']?.toString() ?? '';
    Get.toNamed('/customer-form');
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    loading.value = true;
    try {
      final measurements = {
        'chest': chestCtrl.text.trim(),
        'waist': waistCtrl.text.trim(),
        'hip': hipCtrl.text.trim(),
        'length': lengthCtrl.text.trim(),
        'shoulder': shoulderCtrl.text.trim(),
        'sleeve': sleeveCtrl.text.trim(),
      };

      if (isEditing.value && _editId != null) {
        final updated = CustomerModel(
          id: _editId!,
          name: nameCtrl.text.trim(),
          mobile: mobileCtrl.text.trim(),
          address: addressCtrl.text.trim(),
          notes: notesCtrl.text.trim(),
          createdAt: DateTime.now(),
          measurements: measurements,
        );
        await _repo.update(updated);
        Get.back();
        Get.snackbar(
          'Success',
          'Customer updated',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        final newC = CustomerModel(
          id: '',
          name: nameCtrl.text.trim(),
          mobile: mobileCtrl.text.trim(),
          address: addressCtrl.text.trim(),
          notes: notesCtrl.text.trim(),
          createdAt: DateTime.now(),
          measurements: measurements,
        );
        await _repo.add(newC);
        Get.back();
        Get.snackbar(
          'Success',
          'Customer added',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      loading.value = false;
    }
  }

  Future<void> delete(String id) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete Customer'),
        content: const Text(
          'This will also remove order references. Continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await _repo.delete(id);
      Get.snackbar(
        'Deleted',
        'Customer removed',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void _clearForm() {
    nameCtrl.clear();
    mobileCtrl.clear();
    addressCtrl.clear();
    notesCtrl.clear();
    chestCtrl.clear();
    waistCtrl.clear();
    hipCtrl.clear();
    lengthCtrl.clear();
    shoulderCtrl.clear();
    sleeveCtrl.clear();
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    mobileCtrl.dispose();
    addressCtrl.dispose();
    notesCtrl.dispose();
    searchCtrl.dispose();
    chestCtrl.dispose();
    waistCtrl.dispose();
    hipCtrl.dispose();
    lengthCtrl.dispose();
    shoulderCtrl.dispose();
    sleeveCtrl.dispose();
    super.onClose();
  }
}
