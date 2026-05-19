import 'package:get/get.dart';
import '../../../core/services/auth_service.dart';
import '../../../data/controller/auth_cont.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthService>(() => AuthService());
    Get.lazyPut<AuthController>(() => AuthController());
  }
}