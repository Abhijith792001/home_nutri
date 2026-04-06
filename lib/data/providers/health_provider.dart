import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

class HealthProvider {
  final Health _health = Health();

  HealthProvider() {
    _health.configure();
  }

  Future<bool> requestPermissions() async {
    // Request basic activity recognition first (Android)
    await Permission.activityRecognition.request();

    final permissions = [HealthDataAccess.READ];
    final types = [HealthDataType.STEPS];

    try {
      bool? authResult = await _health
          .hasPermissions(types, permissions: permissions)
          .timeout(const Duration(seconds: 5), onTimeout: () => false);
      bool authorized = authResult ?? false;

      if (!authorized) {
        authorized = await _health
            .requestAuthorization(types, permissions: permissions)
            .timeout(const Duration(seconds: 10), onTimeout: () => false);
      }
      return authorized;
    } catch (e) {
      print("Error requesting health permissions: ${e}");
      return false;
    }
  }

  Future<int> getTodaySteps() async {
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day);

    try {
      bool hasPermissions = await requestPermissions();
      if (!hasPermissions) {
        return 0;
      }

      int? steps = await _health.getTotalStepsInInterval(midnight, now);
      return steps ?? 0;
    } catch (e) {
      print("Error fetching steps: \$e");
      return 0;
    }
  }
}
