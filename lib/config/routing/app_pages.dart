import 'package:get/get.dart';
import '../../module/auth/binding/binding.dart';
import '../../module/auth/view/login_view.dart';
import '../../module/auth/view/register_view.dart';
import '../../module/customer/binding/customer_binding.dart';
import '../../module/customer/view/customer_detail_view.dart';
import '../../module/customer/view/customer_form_view.dart';
import '../../module/dashboard/binding/dashboard_binding.dart';
import '../../module/dashboard/view/dashboard_view.dart';
import '../../module/navigation/binding/shell_binding.dart';
import '../../module/navigation/view/shell_view.dart';
import '../../module/order/binding/order_binding.dart';
import '../../module/order/view/order_detail_view.dart';
import '../../module/order/view/order_form_view.dart';
import '../../module/profile/binding/profile_view.dart';
import '../../module/profile/controller/profile_binding.dart';
import '../../module/splash/binding/splash_binding.dart';
import '../../module/splash/view/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.shell,
      page: () => const ShellView(),
      binding: ShellBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.orderDetail,
      page: () => const OrderDetailView(),
      binding: OrderBinding(),
    ),
    GetPage(
      name: AppRoutes.orderForm,
      page: () => const OrderFormView(),
    ),
    GetPage(
      name: AppRoutes.customerDetail,
      page: () => const CustomerDetailView(),
    ),
    GetPage(
      name: AppRoutes.customerForm,
      page: () => const CustomerFormView(),
      binding: CustomerBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
  ];
}