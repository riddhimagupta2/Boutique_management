import 'package:get/get.dart';

import '../../customer/controller/customer_cont.dart';
import '../../dashboard/controller/dashboard_cont.dart';
import '../../order/controller/order_cont.dart';
import '../../report/controller/report_controller.dart';
import '../../profile/controller/profile_controller.dart';
import '../controller/shell_controller.dart';

class ShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShellController>(() => ShellController());

    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<OrderController>(() => OrderController(), fenix: true);
    Get.lazyPut<CustomerController>(() => CustomerController(), fenix: true);
     Get.lazyPut<ReportController>(() => ReportController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
  }
}