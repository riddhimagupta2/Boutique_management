import 'package:get/get.dart';
import '../controller/order_cont.dart';

class OrderBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<OrderController>()) {
      Get.put<OrderController>(
        OrderController(),
        permanent: true,
      );
    }
  }
}