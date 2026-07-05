import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/order_item.dart';
import '../../../core/utils/app_helpers.dart';
import '../../../core/widgets/section.dart';
import '../controller/order_cont.dart';

class OrderFormView extends GetView<OrderController> {
  const OrderFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Obx(() => Text(
          controller.isEditing.value ? 'Edit Order' : 'New Order',
          style: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.bold, color: AppColors.ink),
        )),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
      ),
      body: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Customer select ──────────────────────────────────────────
              const SectionHeader(title: 'CUSTOMER'),
              const SizedBox(height: 12),

              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedCustomer.value?.id,
                hint: const Text('Select Customer'),
                items: controller.customers
                    .map((c) => DropdownMenuItem(
                  value: c.id,
                  child: Text('${c.name}  ·  ${c.mobile}',
                      style: GoogleFonts.poppins(fontSize: 13)),
                ))
                    .toList(),
                onChanged: (id) {
                  controller.selectedCustomer.value =
                      controller.customers.firstWhere((c) => c.id == id);
                },
                validator: (v) =>
                v == null ? 'Please select a customer' : null,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person_outline,
                      color: AppColors.stone, size: 20),
                ),
              )),

              const SizedBox(height: 20),

              // ── Dates ────────────────────────────────────────────────────
              const SectionHeader(title: 'DATES'),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _DateButton(
                      label: 'Booking Date',
                      dateObs: controller.bookingDate,
                      onTap: () => controller.pickBookingDate(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DateButton(
                      label: 'Delivery Date',
                      dateObs: controller.deliveryDate,
                      onTap: () => controller.pickDeliveryDate(context),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── Priority ─────────────────────────────────────────────────
              const SectionHeader(title: 'PRIORITY'),
              const SizedBox(height: 12),

              Obx(() => Row(
                children: ['low', 'normal', 'urgent'].map((p) {
                  final isSelected = controller.priority.value == p;
                  Color color;
                  switch (p) {
                    case 'urgent':
                      color = AppColors.overdue;
                      break;
                    case 'low':
                      color = AppColors.stone;
                      break;
                    default:
                      color = AppColors.gold;
                  }
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.priority.value = p,
                      child: Container(
                        margin: EdgeInsets.only(right: p != 'urgent' ? 8 : 0),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? color.withOpacity(0.15)
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected ? color : AppColors.dust,
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Text(
                          p.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            fontSize: 11,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: isSelected ? color : AppColors.stone,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              )),

              const SizedBox(height: 20),

              // ── Order Items ──────────────────────────────────────────────
              Row(
                children: [
                  const SectionHeader(title: 'ITEMS'),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: controller.addItem,
                    icon: const Icon(Icons.add, size: 16,
                        color: AppColors.goldDark),
                    label: Text('Add Item',
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: AppColors.goldDark)),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Obx(() {
                if (controller.orderItems.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(20),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.dust,
                          style: BorderStyle.solid),
                    ),
                    child: Text('Tap "Add Item" to add garments',
                        style: GoogleFonts.poppins(
                            color: AppColors.stone, fontSize: 13)),
                  );
                }
                return Column(
                  children: List.generate(
                    controller.orderItems.length,
                        (i) => _ItemCard(index: i),
                  ),
                );
              }),

              const SizedBox(height: 20),

              // ── Payment ──────────────────────────────────────────────────
              const SectionHeader(title: 'PAYMENT'),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.totalAmountCtrl,
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.poppins(fontSize: 14),
                      decoration: const InputDecoration(
                        labelText: 'Total Amount',
                        prefixText: 'Rs. ',
                      ),
                      validator: (v) =>
                      v == null || v.isEmpty ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: controller.advanceCtrl,
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.poppins(fontSize: 14),
                      decoration: const InputDecoration(
                        labelText: 'Advance',
                        prefixText: 'Rs. ',
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              TextFormField(
                controller: controller.remarksCtrl,
                maxLines: 3,
                style: GoogleFonts.poppins(fontSize: 14),
                decoration: const InputDecoration(
                  labelText: 'Remarks (optional)',
                  prefixIcon: Icon(Icons.notes_outlined,
                      color: AppColors.stone, size: 20),
                ),
              ),

              const SizedBox(height: 36),

              // ── Save ─────────────────────────────────────────────────────
              Obx(() => ElevatedButton(
                onPressed:
                controller.loading.value ? null : controller.save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  foregroundColor: AppColors.ink,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: controller.loading.value
                    ? const CircularProgressIndicator()
                    : Text(
                  controller.isEditing.value
                      ? 'UPDATE ORDER'
                      : 'CREATE ORDER',
                  style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w700, fontSize: 14),
                ),
              )),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemCard extends GetView<OrderController> {
  final int index;
  const _ItemCard({required this.index});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final item = controller.orderItems[index];
      return Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.dust),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text('Item ${index + 1}',
                    style: GoogleFonts.montserrat(
                        fontSize: 10,
                        letterSpacing: 1.5,
                        color: AppColors.stone)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close,
                      size: 18, color: AppColors.stone),
                  onPressed: () => controller.removeItem(index),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: item.itemName,
              onChanged: (v) =>
                  controller.updateItem(index, itemName: v),
              style: GoogleFonts.poppins(fontSize: 13),
              decoration: const InputDecoration(
                labelText: 'Item (e.g. Suit, Blouse)',
                contentPadding:
                EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: item.workType,
              items: kWorkTypes
                  .map((w) => DropdownMenuItem(
                  value: w,
                  child: Text(w,
                      style: GoogleFonts.poppins(fontSize: 13))))
                  .toList(),
              onChanged: (v) =>
                  controller.updateItem(index, workType: v),
              decoration: const InputDecoration(
                labelText: 'Work Type',
                contentPadding:
                EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue:
              item.price > 0 ? item.price.toString() : '',
              keyboardType: TextInputType.number,
              onChanged: (v) => controller.updateItem(index,
                  price: double.tryParse(v) ?? 0),
              style: GoogleFonts.poppins(fontSize: 13),
              decoration: const InputDecoration(
                labelText: 'Price (optional)',
                prefixText: 'Rs. ',
                contentPadding:
                EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _DateButton extends StatelessWidget {
  final String label;
  final Rx<DateTime> dateObs;
  final VoidCallback onTap;

  const _DateButton({
    required this.label,
    required this.dateObs,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.dust),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.montserrat(
                    fontSize: 10, color: AppColors.stone, letterSpacing: 1)),
            const SizedBox(height: 4),
            Obx(() => Text(
              Helpers.formatDate(dateObs.value),
              style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink),
            )),
          ],
        ),
      ),
    );
  }
}