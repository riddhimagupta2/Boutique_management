import 'package:boutiqque_house/module/auth/binding/binding.dart';
import 'package:get/get.dart';
import '../../module/auth/view/login_view.dart';
import '../../module/auth/view/register_view.dart';
import '../../module/dashboard/binding/dashboard_binding.dart';
import '../../module/dashboard/view/dashboard_view.dart';
import '../../module/splash/binding/splash_binding.dart';
import '../../module/splash/view/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [

    // ✅ Splash — initial route
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    // ✅ Login
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),

    // ✅ Register
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),

    // ✅ Dashboard
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
  ];
}