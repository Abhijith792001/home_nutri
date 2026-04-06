import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:nutri_cal/core/utils/constants.dart';
import 'package:nutri_cal/data/models/day_summary.dart';
import 'package:nutri_cal/data/models/food_entry.dart';

class HiveDbProvider {
  late Box<FoodEntry> _foodBox;
  late Box<DaySummary> _summaryBox;

  Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(FoodEntryAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DaySummaryAdapter());
    }

    _foodBox = await Hive.openBox<FoodEntry>(Constants.foodBox);
    _summaryBox = await Hive.openBox<DaySummary>(Constants.summaryBox);
  }

  String _getTodayKey() {
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  // --- Day Summary Methods ---
  DaySummary getTodaySummary() {
    final key = _getTodayKey();
    if (_summaryBox.containsKey(key)) {
      return _summaryBox.get(key)!;
    } else {
      final summary = DaySummary(
        dateKey: key,
        stepGoal: Constants.defaultStepGoal,
        calorieGoal: Constants.defaultCalorieGoal,
        waterGlasses: 0,
      );
      _summaryBox.put(key, summary);
      return summary;
    }
  }

  Future<void> updateWaterGlasses(int amount) async {
    final summary = getTodaySummary();
    summary.waterGlasses += amount;
    if (summary.waterGlasses < 0) summary.waterGlasses = 0;
    await summary.save();
  }

  // --- Food Entry Methods ---
  List<FoodEntry> getTodayFoods() {
    final today = _getTodayKey();
    return _foodBox.values.where((entry) {
      return DateFormat('yyyy-MM-dd').format(entry.timestamp) == today;
    }).toList();
  }

  Future<void> addFood(FoodEntry entry) async {
    await _foodBox.put(entry.id, entry);
  }

  Future<void> deleteFood(String id) async {
    await _foodBox.delete(id);
  }

  int getTodayCaloriesConsumed() {
    final foods = getTodayFoods();
    return foods.fold(0, (sum, item) => sum + item.calories);
  }
}
