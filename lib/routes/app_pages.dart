import 'package:get/get.dart';
import '../features/employee/presentation/bindings/employee_binding.dart';
import '../features/employee/presentation/pages/employee_details_page.dart';
import '../features/employee/presentation/pages/employee_list_page.dart';
import '../features/splash/presentation/bindings/splash_binding.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.employees,
      page: () => const EmployeeListPage(),
      binding: EmployeeBinding(),
    ),
    GetPage(
      name: AppRoutes.employeeDetails,
      page: () => const EmployeeDetailsPage(),
      binding: EmployeeDetailsBinding(),
    ),
  ];
}
