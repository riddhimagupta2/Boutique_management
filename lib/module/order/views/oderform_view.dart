import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../config/utils/app_colours.dart';
import '../../../config/utils/app_constants.dart';
import '../../../data/controller/customer_cont.dart';
import '../../../data/controller/order_cont.dart';
import '../../../data/models/customer_model.dart';
import '../../../data/models/order_item.dart';
import '../../../data/models/order_model.dart';

class OrderFormView extends StatefulWidget {
  const OrderFormView({super.key});
  @override
  State<OrderFormView> createState() => _OrderFormViewState();
}

class _OrderFormViewState extends State<OrderFormView> {
  final ctrl = Get.find<OrderController>();
  final custCtrl = Get.find<CustomerController>();

  CustomerModel? selectedCustomer;
  DateTime deliveryDate = DateTime.now().add(const Duration(days: 30));
  OrderPriority priority = OrderPriority.normal;
  final totalCtrl = TextEditingController();
  final advanceCtrl = TextEditingController();
  final remarksCtrl = TextEditingController();
  final items = <_ItemRow>[];
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _addItem();
  }

  void _addItem() {
    setState(() => items.add(_ItemRow()));
  }

  Future<void> _submit() async {
    if (selectedCustomer == null) {
      Get.snackbar('Error', 'Please select a customer');
      return;
    }
    if (!formKey.currentState!.validate()) return;
    final orderItems = items
        .map(
          (r) => OrderItemModel(
            itemName: r.nameCtrl.text.trim(),
            workType: r.selectedWork,
          ),
        )
        .toList();

    await ctrl.createOrder(
      customerId: selectedCustomer!.id,
      customerName: selectedCustomer!.name,
      deliveryDate: deliveryDate,
      priority: priority,
      totalAmount: double.tryParse(totalCtrl.text) ?? 0,
      advanceAmount: double.tryParse(advanceCtrl.text) ?? 0,
      items: orderItems,
      remarks: remarksCtrl.text.trim(),
      customerMobile: selectedCustomer!.mobile,
    );
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Order'),
        actions: [
          Obx(
            () => ctrl.isLoading.value
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : TextButton(
                    onPressed: _submit,
                    child: const Text(
                      'Save',
                      style: TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Label('Customer'),
            Obx(
              () => DropdownButtonFormField<CustomerModel>(
                value: selectedCustomer,
                hint: const Text('Select customer'),
                isExpanded: true,
                decoration: const InputDecoration(),
                items: custCtrl.customers
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Text(
                          '${c.name}  ·  ${c.mobile}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => selectedCustomer = v),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label('Delivery Date'),
                      GestureDetector(
                        onTap: () async {
                          final d = await showDatePicker(
                            context: context,
                            initialDate: deliveryDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );
                          if (d != null) setState(() => deliveryDate = d);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cream,
                            border: Border.all(color: AppColors.dust),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            DateFormat('dd MMM yyyy').format(deliveryDate),
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label('Priority'),
                      SegmentedButton<OrderPriority>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                            value: OrderPriority.normal,
                            label: Text('Normal'),
                          ),
                          ButtonSegment(
                            value: OrderPriority.urgent,
                            label: Text('Urgent'),
                          ),
                        ],
                        selected: {priority},
                        onSelectionChanged: (s) =>
                            setState(() => priority = s.first),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label('Total (Rs.)'),
                      TextFormField(
                        controller: totalCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(hintText: '0'),
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label('Advance (Rs.)'),
                      TextFormField(
                        controller: advanceCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(hintText: '0'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Items',
                  style: TextStyle(
                    fontFamily: 'Cormorant',
                    fontSize: 18,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                TextButton.icon(
                  onPressed: _addItem,
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add Item'),
                ),
              ],
            ),
            Card(
              child: Column(
                children: items
                    .asMap()
                    .entries
                    .map(
                      (e) => _ItemRowWidget(
                        row: e.value,
                        index: e.key,
                        onRemove: items.length > 1
                            ? () => setState(() => items.removeAt(e.key))
                            : null,
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),

            _Label('Remarks (optional)'),
            TextFormField(
              controller: remarksCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'Fabric notes, fitting preferences…',
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ItemRow {
  final nameCtrl = TextEditingController();
  WorkType selectedWork = WorkType.stitching;
}

class _ItemRowWidget extends StatefulWidget {
  final _ItemRow row;
  final int index;
  final VoidCallback? onRemove;
  const _ItemRowWidget({required this.row, required this.index, this.onRemove});
  @override
  State<_ItemRowWidget> createState() => _ItemRowWidgetState();
}

class _ItemRowWidgetState extends State<_ItemRowWidget> {
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
    child: Row(
      children: [
        Text(
          '${widget.index + 1}.',
          style: const TextStyle(color: AppColors.stone, fontSize: 12),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: TextFormField(
            controller: widget.row.nameCtrl,
            decoration: const InputDecoration(hintText: 'Item name'),
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: DropdownButtonFormField<WorkType>(
            value: widget.row.selectedWork,
            isExpanded: true,
            decoration: const InputDecoration(),
            items: WorkType.values
                .map(
                  (w) => DropdownMenuItem(
                    value: w,
                    child: Text(
                      AppConstants.workTypes[w.index],
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => widget.row.selectedWork = v!),
          ),
        ),
        if (widget.onRemove != null)
          IconButton(
            icon: const Icon(
              Icons.remove_circle_outline,
              color: AppColors.stone,
              size: 20,
            ),
            onPressed: widget.onRemove,
          ),
      ],
    ),
  );
}

Widget _Label(String t) => Padding(
  padding: const EdgeInsets.only(bottom: 6),
  child: Text(
    t,
    style: const TextStyle(
      fontSize: 10,
      letterSpacing: 1.5,
      color: AppColors.stone,
      fontWeight: FontWeight.w500,
    ),
  ),
);
