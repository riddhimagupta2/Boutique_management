import 'package:get/get.dart';

import '../core/services/auth_service.dart';
import '../core/services/firestore_service.dart';
import '../core/services/connectivity_service.dart';
import '../core/services/notification_service.dart';
import '../core/services/qr_service.dart';
import '../core/services/error_handler.dart';
import '../core/services/session_service.dart';
import '../module/order/controller/order_cont.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthService>(AuthService.instance, permanent: true);
    Get.put<FirestoreService>(FirestoreService.instance, permanent: true);
    Get.put<ConnectivityService>(ConnectivityService(), permanent: true);
    Get.put<NotificationService>(NotificationService(), permanent: true);
    Get.put<QrService>(QrService(), permanent: true);
    
    final errService = Get.put<ErrorHandlerService>(ErrorHandlerService(), permanent: true);
    errService.init();
    
    Get.put<SessionService>(SessionService(), permanent: true);

    Get.put<OrderController>(OrderController(), permanent: true);
  }
}
