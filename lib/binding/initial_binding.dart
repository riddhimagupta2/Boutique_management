import 'package:get/get.dart';

import '../core/services/auth_service.dart';
import '../core/services/firestore_service.dart';
import '../module/order/controller/order_cont.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthService>(AuthService.instance, permanent: true);

    Get.put<FirestoreService>(FirestoreService.instance, permanent: true);

    Get.put<OrderController>(OrderController(), permanent: true);
  }
}
