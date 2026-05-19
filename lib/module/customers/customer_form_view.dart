import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/utils/app_colours.dart';
import '../../data/controller/customer_cont.dart';
import '../../data/models/customer_model.dart';

class CustomerFormView extends GetView<CustomerController> {
  const CustomerFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final CustomerModel? existing = Get.arguments;
    final isEdit = existing != null;

    if (isEdit) controller.populateForm(existing!);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Customer' : 'New Customer'),
        actions: [
          Obx(
            () => controller.isLoading.value
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : TextButton(
                    onPressed: () => controller.saveCustomer(existing?.id),
                    child: Text(
                      isEdit ? 'Update' : 'Save',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Section('Basic Information'),
          _Field(ctrl: controller.nameCtrl, label: 'Full Name', required: true),
          _Field(
            ctrl: controller.mobileCtrl,
            label: 'Mobile Number',
            type: TextInputType.phone,
            required: true,
          ),
          _Field(ctrl: controller.addressCtrl, label: 'Address'),
          _Field(
            ctrl: controller.notesCtrl,
            label: 'Preferences / Notes',
            lines: 2,
          ),
          const SizedBox(height: 8),

          _Section('Measurements (inches)'),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 3.0,
            children: [
              _MeasField(ctrl: controller.bustCtrl, label: 'Bust'),
              _MeasField(ctrl: controller.waistCtrl, label: 'Waist'),
              _MeasField(ctrl: controller.hipCtrl, label: 'Hip'),
              _MeasField(ctrl: controller.lengthCtrl, label: 'Length'),
              _MeasField(ctrl: controller.sleeveCtrl, label: 'Sleeve'),
              _MeasField(ctrl: controller.shoulderCtrl, label: 'Shoulder'),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

Widget _Section(String t) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: Text(
    t,
    style: const TextStyle(
      fontFamily: 'Cormorant',
      fontSize: 20,
      fontWeight: FontWeight.w300,
    ),
  ),
);

Widget _Field({
  required TextEditingController ctrl,
  required String label,
  bool required = false,
  int lines = 1,
  TextInputType type = TextInputType.text,
}) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: TextFormField(
    controller: ctrl,
    keyboardType: type,
    maxLines: lines,
    decoration: InputDecoration(labelText: label),
    validator: required
        ? (v) => v!.trim().isEmpty ? '$label is required' : null
        : null,
  ),
);

Widget _MeasField({
  required TextEditingController ctrl,
  required String label,
}) => TextField(
  controller: ctrl,
  keyboardType: const TextInputType.numberWithOptions(decimal: true),
  decoration: InputDecoration(
    labelText: label,
    suffixText: '"',
    suffixStyle: const TextStyle(color: AppColors.stone),
  ),
);
