import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/app_routes.dart';
import '../../config/utils/app_colours.dart';
import '../../data/controller/customer_cont.dart';


class CustomersView extends GetView<CustomerController> {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customers')),
      body: Column(children: [

        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            onChanged: (v) => controller.searchQuery.value = v.toLowerCase(),
            decoration: const InputDecoration(
              hintText: 'Search by name or mobile…',
              prefixIcon: Icon(Icons.search, size: 18),
            ),
          ),
        ),
        // Customer list
        Expanded(
          child: Obx(() => ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: controller.filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final c = controller.filtered[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.gold.withOpacity(0.15),
                    child: Text(c.name[0].toUpperCase(),
                        style: const TextStyle(color: AppColors.ink,
                            fontWeight: FontWeight.w600)),
                  ),
                  title: Text(c.name,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  subtitle: Text(c.mobile,
                      style: const TextStyle(fontSize: 12, color: AppColors.stone)),
                  trailing: const Icon(Icons.chevron_right, color: AppColors.stone),
                  onTap: () => Get.toNamed(
                      AppRoutes.customerForm, arguments: c),
                ),
              );
            },
          )),
        ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(AppRoutes.customerForm),
        label: const Text('Add Customer'),
        icon: const Icon(Icons.person_add),
      ),
    );
  }
}