import 'package:get/get.dart';

import '../../customer/controller/customer_cont.dart';
import '../../dashboard/controller/dashboard_cont.dart';
import '../../order/controller/order_cont.dart';
import '../controller/shell_controller.dart';

class ShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShellController>(() => ShellController());

    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<OrderController>(() => OrderController(), fenix: true);
    Get.lazyPut<CustomerController>(() => CustomerController(), fenix: true);
      }
}