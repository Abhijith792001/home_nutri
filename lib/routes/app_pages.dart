import 'package:get/get.dart';
import 'package:nutri_cal/modules/dashboard/bindings/dashboard_binding.dart';
import 'package:nutri_cal/modules/dashboard/views/dashboard_view.dart';
import 'package:nutri_cal/modules/food_log/bindings/food_log_binding.dart';
import 'package:nutri_cal/modules/food_log/views/food_log_view.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.DASHBOARD;

  static final routes = [
    GetPage(
      name: Routes.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.FOOD_LOG,
      page: () => const FoodLogView(),
      binding: FoodLogBinding(),
    ),
  ];
}
