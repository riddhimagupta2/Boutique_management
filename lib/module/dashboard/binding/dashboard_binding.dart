import 'package:get/get.dart';

import '../controller/dashboard_cont.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(
          () => DashboardController(),
      fenix: true,
    );
  }
}