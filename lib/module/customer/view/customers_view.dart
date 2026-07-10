import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_colour.dart';
import '../../../core/models/customer_model.dart';
import '../controller/customer_cont.dart';

class CustomersView extends GetView<CustomerController> {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: controller.startAdd,
        child: Icon(Icons.person_add, color: Colors.white, size: 24.sp),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 12.h),
              child: Row(
                children: [
                  Text(
                    'Customers',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.ink,
                    ),
                  ),
                  const Spacer(),
                  Obx(
                    () => Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.goldLight,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        '${controller.customers.length}',
                        style: GoogleFonts.poppins(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.goldDark,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: TextField(
                controller: controller.searchCtrl,
                decoration: InputDecoration(
                  hintText: 'Search by name or mobile…',
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.stone,
                    size: 20.sp,
                  ),
                  suffixIcon: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller.searchCtrl,
                    builder: (_, value, __) {
                      if (value.text.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return IconButton(
                        icon: Icon(Icons.clear, size: 20.sp),
                        onPressed: controller.searchCtrl.clear,
                      );
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),

            Expanded(
              child: Obx(() {
                if (controller.initialLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = controller.filtered;
                if (list.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 60.sp,
                          color: AppColors.dust,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          'No customers yet',
                          style: GoogleFonts.poppins(
                            color: AppColors.stone,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    if (width > 600) {
                      final columns = width > 900 ? 3 : 2;
                      return GridView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 10.h,
                        ),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h,
                          childAspectRatio: 2.8,
                        ),
                        itemCount: list.length,
                        itemBuilder: (_, i) => _CustomerTile(
                          customer: list[i],
                          onEdit: () => controller.startEdit(list[i]),
                          onDelete: () => controller.delete(list[i].id),
                          onTap: () => Get.toNamed(
                            '/customer-detail',
                            arguments: list[i].id,
                          ),
                        ),
                      );
                    } else {
                      return ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 4.h,
                        ),
                        itemCount: list.length,
                        separatorBuilder: (_, __) => SizedBox(height: 8.h),
                        itemBuilder: (_, i) => _CustomerTile(
                          customer: list[i],
                          onEdit: () => controller.startEdit(list[i]),
                          onDelete: () => controller.delete(list[i].id),
                          onTap: () => Get.toNamed(
                            '/customer-detail',
                            arguments: list[i].id,
                          ),
                        ),
                      );
                    }
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomerTile extends StatelessWidget {
  final CustomerModel customer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const _CustomerTile({
    required this.customer,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.dust),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22.r,
              backgroundColor: AppColors.goldLight,
              child: Text(
                customer.name.isNotEmpty ? customer.name[0].toUpperCase() : '?',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: AppColors.goldDark,
                  fontSize: 18.sp,
                ),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    customer.name,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    customer.mobile,
                    style: GoogleFonts.poppins(
                      color: AppColors.stone,
                      fontSize: 12.sp,
                    ),
                  ),
                  if (customer.address.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    Text(
                      customer.address,
                      style: GoogleFonts.poppins(
                        color: AppColors.stone,
                        fontSize: 11.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'edit') onEdit();
                if (v == 'delete') onDelete();
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(
                  value: 'delete',
                  child: Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ],
              icon: Icon(Icons.more_vert, color: AppColors.stone, size: 20.sp),
            ),
          ],
        ),
      ),
    );
  }
}
