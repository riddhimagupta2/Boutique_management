import 'package:boutiqque_house/data/controller/order_cont.dart';
import 'package:get/get.dart';
import '../../../data/controller/customer_cont.dart';
import '../../../data/controller/dashboard_cont.dart';


class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => CustomerController());
    Get.lazyPut(() => OrderController());
  }
}