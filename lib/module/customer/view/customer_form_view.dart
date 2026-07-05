import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/widgets/section.dart';
import '../controller/customer_cont.dart';

class CustomerFormView extends GetView<CustomerController> {
  const CustomerFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Obx(() => Text(
          controller.isEditing.value ? 'Edit Customer' : 'New Customer',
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
              // ── Basic Info ───────────────────────────────────────────────
              const SectionHeader(title: 'BASIC INFO'),
              const SizedBox(height: 12),

              _field(
                controller: controller.nameCtrl,
                label: 'Full Name',
                icon: Icons.person_outline,
                validator: (v) =>
                v == null || v.isEmpty ? 'Name is required' : null,
              ),
              const SizedBox(height: 14),

              _field(
                controller: controller.mobileCtrl,
                label: 'Mobile Number',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Mobile is required';
                  if (v.length < 10) return 'Enter valid number';
                  return null;
                },
              ),
              const SizedBox(height: 14),

              _field(
                controller: controller.addressCtrl,
                label: 'Address (optional)',
                icon: Icons.location_on_outlined,
                maxLines: 2,
              ),
              const SizedBox(height: 14),

              _field(
                controller: controller.notesCtrl,
                label: 'Notes / Preferences (optional)',
                icon: Icons.notes_outlined,
                maxLines: 3,
              ),

              const SizedBox(height: 28),

              // ── Measurements ─────────────────────────────────────────────
              const SectionHeader(title: 'MEASUREMENTS (inches)'),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _field(
                      controller: controller.chestCtrl,
                      label: 'Chest',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _field(
                      controller: controller.waistCtrl,
                      label: 'Waist',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _field(
                      controller: controller.hipCtrl,
                      label: 'Hip',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _field(
                      controller: controller.lengthCtrl,
                      label: 'Length',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _field(
                      controller: controller.shoulderCtrl,
                      label: 'Shoulder',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _field(
                      controller: controller.sleeveCtrl,
                      label: 'Sleeve',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // ── Save button ───────────────────────────────────────────────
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
                      ? 'UPDATE CUSTOMER'
                      : 'SAVE CUSTOMER',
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

  Widget _field({
    required TextEditingController controller,
    required String label,
    IconData? icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      style: GoogleFonts.poppins(fontSize: 14, color: AppColors.ink),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon:
        icon != null ? Icon(icon, color: AppColors.stone, size: 20) : null,
      ),
    );
  }
}