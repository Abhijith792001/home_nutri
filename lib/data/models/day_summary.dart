import 'package:hive/hive.dart';

part 'day_summary.g.dart';

@HiveType(typeId: 1)
class DaySummary extends HiveObject {
  @HiveField(0)
  final String dateKey; // Format: YYYY-MM-DD

  @HiveField(1)
  int waterGlasses;

  @HiveField(2)
  int stepGoal;

  @HiveField(3)
  int calorieGoal;

  DaySummary({
    required this.dateKey,
    this.waterGlasses = 0,
    this.stepGoal = 10000,
    this.calorieGoal = 2000,
  });
}
