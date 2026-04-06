import 'package:get/get.dart';
import 'package:nutri_cal/data/models/day_summary.dart';
import 'package:nutri_cal/data/models/food_entry.dart';
import 'package:nutri_cal/data/providers/health_provider.dart';
import 'package:nutri_cal/data/providers/hive_db_provider.dart';

class DashboardController extends GetxController {
  final HiveDbProvider dbProvider = Get.find<HiveDbProvider>();
  final HealthProvider healthProvider = Get.find<HealthProvider>();

  // Observables
  var todaySteps = 0.obs;
  var stepGoal = 10000.obs;
  
  var caloriesConsumed = 0.obs;
  var calorieGoal = 2000.obs;

  var waterGlasses = 0.obs;
  var waterGoal = 8.obs;

  var todayFoods = <FoodEntry>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  void loadDashboardData() async {
    isLoading.value = true;
    
    // Load local DB data
    DaySummary summary = dbProvider.getTodaySummary();
    stepGoal.value = summary.stepGoal;
    calorieGoal.value = summary.calorieGoal;
    waterGlasses.value = summary.waterGlasses;
    
    todayFoods.value = dbProvider.getTodayFoods();
    caloriesConsumed.value = dbProvider.getTodayCaloriesConsumed();

    // Fetch steps from Health Connect / Apple Health
    todaySteps.value = await healthProvider.getTodaySteps();

    isLoading.value = false;
  }

  void refreshData() {
    loadDashboardData();
  }

  void addWater() async {
    await dbProvider.updateWaterGlasses(1);
    waterGlasses.value += 1;
  }

  void removeWater() async {
    if (waterGlasses.value > 0) {
      await dbProvider.updateWaterGlasses(-1);
      waterGlasses.value -= 1;
    }
  }

  void deleteFood(String id) async {
    await dbProvider.deleteFood(id);
    refreshData();
  }
}
