import 'package:get/get.dart';
import 'package:nutri_cal/modules/food_log/controllers/food_log_controller.dart';

class FoodLogBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FoodLogController>(() => FoodLogController());
  }
}
