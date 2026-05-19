import 'package:get/get.dart';
import '../core/services/auth_service.dart';
import '../data/controller/auth_cont.dart';
import '../module/auths/binding/auth_binding.dart';
import '../module/auths/view/login_view.dart';
import '../module/customers/customer_form_view.dart';
import '../module/customers/customer_view.dart';
import '../module/dashboard/binding/dashboard_binding.dart';
import '../module/dashboard/view/dashboard_view.dart';
import '../module/order/views/oderform_view.dart';
import '../module/order/views/order_view.dart';
import '../module/order/views/orderdetail_view.dart';
import '../module/tracking/view/tracking_view.dart';
import 'app_routes.dart';


class AppPages {
  
  
  static const initial = AppRoutes.login;

  static final List<GetPage> routes = [

    
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
      transition: Transition.fadeIn,
    ),

    
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
      transition: Transition.fadeIn,
    ),

    
    GetPage(
      name: AppRoutes.customers,
      page: () => const CustomersView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.customerForm,
      page: () => const CustomerFormView(),
      transition: Transition.rightToLeft,
    ),

    
    GetPage(
      name: AppRoutes.orders,
      page: () => const OrdersView(),
      binding: DashboardBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.orderDetail,
      page: () => const OrderDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.orderForm,
      page: () => const OrderFormView(),
      transition: Transition.downToUp,  
    ),

    
    // GetPage(
    //   name: AppRoutes.deliveries,
    //   page: () => const DeliveriesView(),
    //   transition: Transition.rightToLeft,
    // ),
    //
    //
    // GetPage(
    //   name: AppRoutes.reports,
    //   page: () => const ReportsView(),
    //   transition: Transition.rightToLeft,
    // ),

    
    
    
    GetPage(
      name: AppRoutes.tracking,
      page: () => const TrackingView(),
      transition: Transition.fadeIn,
    ),
  ];
}