import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../config/theme/app_colour.dart';
import '../../../config/theme/app_textstyle.dart';
import '../../../core/models/order_item.dart';
import '../../../core/utils/app_helpers.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../core/widgets/section.dart';
import '../controller/order_cont.dart';

class OrderFormView extends GetView<OrderController> {
  const OrderFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Obx(() => Text(
          controller.isEditing.value ? 'Edit Order' : 'New Order',
          style: AppTextStyles.display(context).copyWith(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold, color: AppColors.ink),
        )),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.ink),
      ),
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.all(20.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Customer select ──────────────────────────────────────────
                  const SectionHeader(title: 'CUSTOMER'),
                  SizedBox(height: 12.h),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Obx(() => DropdownButtonFormField<String>(
                          value: controller.selectedCustomer.value?.id,
                          hint: Text('Select Customer', style: AppTextStyles.body(context)),
                          items: controller.customers
                              .map((c) => DropdownMenuItem(
                            value: c.id,
                            child: Text('${c.name}  ·  ${c.mobile}',
                                style: AppTextStyles.bodyMedium(context).copyWith(fontSize: 13.sp)),
                          ))
                              .toList(),
                          onChanged: (id) {
                            controller.selectedCustomer.value =
                                controller.customers.firstWhere((c) => c.id == id);
                          },
                          validator: (v) =>
                          v == null ? 'Please select a customer' : null,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.person_outline,
                                color: AppColors.stone, size: 20.sp),
                          ),
                        )),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: AppColors.dust),
                        ),
                        child: IconButton(
                          icon: Icon(Icons.person_add_alt_1, color: AppColors.primaryDark, size: 22.sp),
                          onPressed: () => Get.toNamed('/customer-form'),
                          tooltip: 'Add New Customer',
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // ── Dates ────────────────────────────────────────────────────
                  const SectionHeader(title: 'DATES'),
                  SizedBox(height: 12.h),

                  Row(
                    children: [
                      Expanded(
                        child: _DateButton(
                          label: 'Booking Date',
                          dateObs: controller.bookingDate,
                          onTap: () => controller.pickBookingDate(context),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: _DateButton(
                          label: 'Delivery Date',
                          dateObs: controller.deliveryDate,
                          onTap: () => controller.pickDeliveryDate(context),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // ── Priority ─────────────────────────────────────────────────
                  const SectionHeader(title: 'PRIORITY'),
                  SizedBox(height: 12.h),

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
                            margin: EdgeInsets.only(right: p != 'urgent' ? 8.w : 0),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? color.withOpacity(0.15)
                                  : AppColors.white,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(
                                color: isSelected ? color : AppColors.dust,
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            child: Text(
                              p.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: AppTextStyles.caption(context).copyWith(
                                fontSize: 11.sp,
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

                  SizedBox(height: 20.h),

                  // ── Order Items ──────────────────────────────────────────────
                  Row(
                    children: [
                      const SectionHeader(title: 'ITEMS'),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: controller.addItem,
                        icon: Icon(Icons.add, size: 16.sp,
                            color: AppColors.goldDark),
                        label: Text('Add Item',
                            style: AppTextStyles.bodyMedium(context).copyWith(
                                fontSize: 12.sp, color: AppColors.goldDark)),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),

                  Obx(() {
                    if (controller.orderItems.isEmpty) {
                      return Container(
                        padding: EdgeInsets.all(20.r),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.dust,
                              style: BorderStyle.solid),
                        ),
                        child: Text('Tap "Add Item" to add garments',
                            style: AppTextStyles.body(context).copyWith(
                                color: AppColors.stone, fontSize: 13.sp)),
                      );
                    }
                    return Column(
                      children: List.generate(
                        controller.orderItems.length,
                            (i) => _ItemCard(index: i),
                      ),
                    );
                  }),

                  SizedBox(height: 20.h),

                  // ── Payment ──────────────────────────────────────────────────
                  const SectionHeader(title: 'PAYMENT'),
                  SizedBox(height: 12.h),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: controller.totalAmountCtrl,
                          keyboardType: TextInputType.number,
                          labelText: 'Total Amount',
                          hint: '0',
                          validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomTextField(
                          controller: controller.advanceCtrl,
                          keyboardType: TextInputType.number,
                          labelText: 'Advance',
                          hint: '0',
                          validator: (v) => null,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  CustomTextField(
                    controller: controller.remarksCtrl,
                    maxLines: 3,
                    labelText: 'Remarks (optional)',
                    icon: Icons.notes_outlined,
                  ),

                  SizedBox(height: 36.h),

                  // ── Save ─────────────────────────────────────────────────────
                  Obx(() => CustomButton(
                    onPressed: controller.save,
                    loading: controller.loading.value,
                    title: controller.isEditing.value
                        ? 'UPDATE ORDER'
                        : 'CREATE ORDER',
                  )),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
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
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.dust),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text('Item ${index + 1}',
                    style: AppTextStyles.caption(context).copyWith(
                        fontSize: 10.sp,
                        color: AppColors.stone)),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.close,
                      size: 18.sp, color: AppColors.stone),
                  onPressed: () => controller.removeItem(index),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              initialValue: item.itemName,
              onChanged: (v) => controller.updateItem(index, itemName: v),
              labelText: 'Item (e.g. Suit, Blouse)',
              validator: (v) => v == null || v.isEmpty ? 'Item name required' : null,
            ),
            SizedBox(height: 8.h),
            DropdownButtonFormField<String>(
              value: item.workType,
              items: kWorkTypes
                  .map((w) => DropdownMenuItem(
                  value: w,
                  child: Text(w,
                      style: AppTextStyles.body(context).copyWith(fontSize: 13.sp))))
                  .toList(),
              onChanged: (v) =>
                  controller.updateItem(index, workType: v),
              decoration: InputDecoration(
                labelText: 'Work Type',
                contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              ),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              initialValue: item.price > 0 ? item.price.toStringAsFixed(0) : '',
              onChanged: (v) => controller.updateItem(index, price: double.tryParse(v) ?? 0),
              keyboardType: TextInputType.number,
              labelText: 'Price (optional)',
              validator: (v) => null,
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
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.dust),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: AppTextStyles.caption(context).copyWith(
                    fontSize: 10.sp, color: AppColors.stone)),
            SizedBox(height: 4.h),
            Obx(() => Text(
              Helpers.formatDate(dateObs.value),
              style: AppTextStyles.bodyBold(context).copyWith(
                  fontSize: 13.sp,
                  color: AppColors.ink),
            )),
          ],
        ),
      ),
    );
  }
}