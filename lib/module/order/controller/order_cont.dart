import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../../core/models/customer_model.dart';
import '../../../core/models/order_item.dart';
import '../../../core/models/order_model.dart';
import '../../../core/models/payment_model.dart';
import '../../../data/repo/customer_repo.dart';
import '../../../data/repo/order_repo.dart';

class OrderController extends GetxController {
  final OrderRepository _repo = OrderRepository();
  final CustomerRepository _customerRepo = CustomerRepository();

  final RxList<OrderModel> allOrders = <OrderModel>[].obs;
  final RxList<OrderModel> filtered = <OrderModel>[].obs;
  final RxList<CustomerModel> customers = <CustomerModel>[].obs;

  final formKey = GlobalKey<FormState>();

  final remarksCtrl = TextEditingController();
  final totalAmountCtrl = TextEditingController();
  final advanceCtrl = TextEditingController();
  final searchCtrl = TextEditingController();

  final payAmtCtrl = TextEditingController();
  final payNoteCtrl = TextEditingController();

  final Rx<CustomerModel?> selectedCustomer = Rx<CustomerModel?>(null);

  final Rx<DateTime> bookingDate = DateTime.now().obs;

  final Rx<DateTime> deliveryDate = DateTime.now()
      .add(const Duration(days: 14))
      .obs;

  final RxString priority = 'normal'.obs;

  final RxString filterStatus = 'all'.obs;

  final RxString selectedPayMethod = 'cash'.obs;

  final RxBool loading = false.obs;

  final RxBool isEditing = false.obs;

  final RxList<OrderItemModel> orderItems = <OrderItemModel>[].obs;

  String? _editId;

  final RxBool initialLoading = true.obs;

  @override
  void onInit() {
    super.onInit();

    _repo.watchAll().listen(
      (orders) {
        allOrders.assignAll(orders);
        _applyFilter();
        initialLoading.value = false;
      },
      onError: (_) {
        initialLoading.value = false;
      },
    );

    _customerRepo.watchAll().listen((list) {
      customers.assignAll(list);
    });

    searchCtrl.addListener(_applyFilter);
  }

  void setFilter(String status) {
    filterStatus.value = status;
    _applyFilter();
  }

  void _applyFilter() {
    List<OrderModel> list = List.from(allOrders);

    final query = searchCtrl.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      list = list.where((order) {
        return order.customerName.toLowerCase().contains(query) ||
            order.customerMobile.contains(query) ||
            order.orderNumber.toLowerCase().contains(query);
      }).toList();
    }

    if (filterStatus.value != 'all') {
      list = list.where((order) {
        return order.status == filterStatus.value;
      }).toList();
    }

    filtered.assignAll(list);
  }

  void addItem() {
    orderItems.add(
      OrderItemModel(
        id: const Uuid().v4(),
        itemName: '',
        workType: kWorkTypes.first,
      ),
    );
  }

  void removeItem(int index) {
    if (index >= 0 && index < orderItems.length) {
      orderItems.removeAt(index);
    }
  }

  void updateItem(
    int index, {
    String? itemName,
    String? workType,
    String? notes,
    double? price,
    String? status,
  }) {
    final old = orderItems[index];

    orderItems[index] = old.copyWith(
      itemName: itemName,
      workType: workType,
      notes: notes,
      price: price,
      status: status,
    );

    orderItems.refresh();
  }

  Future<void> updateItemStatus(
    String orderId,
    int index,
    String status,
  ) async {
    final order = allOrders.firstWhere((e) => e.id == orderId);

    final items = List<OrderItemModel>.from(order.items);

    items[index] = items[index].copyWith(status: status);

    final updated = order.copyWith(items: items);

    await _repo.update(updated);
  }

  void startAdd() {
    isEditing.value = false;
    _editId = null;

    _clearForm();

    Get.toNamed('/order-form');
  }

  void startEdit(OrderModel order) {
    isEditing.value = true;
    _editId = order.id;

    selectedCustomer.value = customers.firstWhereOrNull(
      (e) => e.id == order.customerId,
    );

    bookingDate.value = order.bookingDate;
    deliveryDate.value = order.deliveryDate;

    priority.value = order.priority;

    remarksCtrl.text = order.remarks;

    totalAmountCtrl.text = order.totalAmount.toStringAsFixed(0);

    advanceCtrl.text = order.advanceAmount.toStringAsFixed(0);

    orderItems.assignAll(order.items);

    Get.toNamed('/order-form');
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedCustomer.value == null) {
      Get.snackbar(
        'Customer',
        'Please select customer.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (orderItems.isEmpty) {
      Get.snackbar(
        'Items',
        'Please add at least one item.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    loading.value = true;

    try {
      final customer = selectedCustomer.value!;

      final total = double.tryParse(totalAmountCtrl.text) ?? 0;

      final advance = double.tryParse(advanceCtrl.text) ?? 0;

      if (isEditing.value) {
        final existing = allOrders.firstWhere((e) => e.id == _editId);

        final updated = existing.copyWith(
          customerId: customer.id,
          customerName: customer.name,
          customerMobile: customer.mobile,
          bookingDate: bookingDate.value,
          deliveryDate: deliveryDate.value,
          priority: priority.value,
          remarks: remarksCtrl.text.trim(),
          totalAmount: total,
          advanceAmount: advance,
          items: orderItems.toList(),
        );

        await _repo.update(updated);

        Get.back();

        Get.snackbar(
          'Success',
          'Order updated successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        final orderNo = await _repo.generateOrderNumber();

        final newOrder = OrderModel(
          id: '',
          orderNumber: orderNo,
          customerId: customer.id,
          customerName: customer.name,
          customerMobile: customer.mobile,
          bookingDate: bookingDate.value,
          deliveryDate: deliveryDate.value,
          priority: priority.value,
          status: 'received',
          totalAmount: total,
          advanceAmount: advance,
          remarks: remarksCtrl.text.trim(),
          items: orderItems.toList(),
          createdAt: DateTime.now(),
        );

        await _repo.add(newOrder);

        Get.back();

        Get.snackbar(
          'Success',
          'Order Created',
          snackPosition: SnackPosition.BOTTOM,
        );
      }

      _applyFilter();
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      loading.value = false;
    }
  }

  Future<void> updateStatus(String orderId, String status) async {
    await _repo.updateStatus(orderId, status);

    _applyFilter();

    Get.snackbar(
      'Success',
      'Status updated to ${kStatusLabels[status]}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> delete(String id) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete Order'),
        content: const Text('Are you sure you want to delete this order?'),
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

    if (confirm != true) return;

    await _repo.delete(id);

    _applyFilter();

    if (Get.currentRoute != '/orders') {
      Get.back();
    }

    Get.snackbar(
      'Deleted',
      'Order removed successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _clearForm() {
    selectedCustomer.value = null;

    bookingDate.value = DateTime.now();

    deliveryDate.value = DateTime.now().add(const Duration(days: 14));

    priority.value = 'normal';

    remarksCtrl.clear();

    totalAmountCtrl.clear();

    advanceCtrl.clear();

    orderItems.clear();
  }

  Future<void> addPayment(OrderModel order) async {
    payAmtCtrl.clear();
    payNoteCtrl.clear();
    selectedPayMethod.value = 'cash';

    await Get.dialog(
      AlertDialog(
        title: Text(
          'Add Payment',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Remaining Balance',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12.sp),
              ),

              SizedBox(height: 5.h),

              Text(
                "₹ ${order.balanceAmount.toStringAsFixed(0)}",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20.h),

              TextField(
                controller: payAmtCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                style: TextStyle(fontSize: 14.sp),
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  prefixText: '₹ ',
                ),
              ),

              SizedBox(height: 12.h),

              Obx(
                () => DropdownButtonFormField<String>(
                  value: selectedPayMethod.value,
                  decoration: const InputDecoration(
                    labelText: "Payment Method",
                  ),
                  items: [
                    DropdownMenuItem(
                      value: "cash",
                      child: Text("Cash", style: TextStyle(fontSize: 13.sp)),
                    ),
                    DropdownMenuItem(
                      value: "upi",
                      child: Text("UPI", style: TextStyle(fontSize: 13.sp)),
                    ),
                    DropdownMenuItem(
                      value: "card",
                      child: Text("Card", style: TextStyle(fontSize: 13.sp)),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      selectedPayMethod.value = v;
                    }
                  },
                ),
              ),

              SizedBox(height: 12.h),

              TextField(
                controller: payNoteCtrl,
                style: TextStyle(fontSize: 14.sp),
                decoration: const InputDecoration(labelText: "Note"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("Cancel", style: TextStyle(fontSize: 13.sp)),
          ),

          ElevatedButton(
            onPressed: () async {
              final amount = double.tryParse(payAmtCtrl.text) ?? 0;

              if (amount <= 0) {
                Get.snackbar(
                  "Invalid Amount",
                  "Enter valid amount",
                  snackPosition: SnackPosition.BOTTOM,
                );
                return;
              }

              final payment = PaymentModel(
                id: '',
                orderId: order.id,
                customerId: order.customerId,
                customerName: order.customerName,
                amount: amount,
                method: selectedPayMethod.value,
                note: payNoteCtrl.text.trim(),
                date: DateTime.now(),
              );

              await _repo.addPayment(payment);
              _applyFilter();

              Get.back();

              Get.snackbar(
                "Success",
                "Payment Added",
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: Text("Save", style: TextStyle(fontSize: 13.sp)),
          ),
        ],
      ),
    );
  }

  Stream<List<PaymentModel>> paymentsForOrder(String orderId) {
    return _repo.watchPaymentsByOrder(orderId);
  }

  Future<void> pickBookingDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: bookingDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      bookingDate.value = picked;
    }
  }

  Future<void> pickDeliveryDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: deliveryDate.value,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      deliveryDate.value = picked;
    }
  }

  @override
  void onClose() {
    remarksCtrl.dispose();

    totalAmountCtrl.dispose();

    advanceCtrl.dispose();

    searchCtrl.dispose();

    payAmtCtrl.dispose();

    payNoteCtrl.dispose();

    super.onClose();
  }
}
