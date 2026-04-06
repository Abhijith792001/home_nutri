import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nutri_cal/core/theme/app_theme.dart';
import 'package:nutri_cal/core/utils/constants.dart';
import 'package:nutri_cal/data/providers/health_provider.dart';
import 'package:nutri_cal/data/providers/hive_db_provider.dart';
import 'package:nutri_cal/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Providers
  final dbProvider = HiveDbProvider();
  await dbProvider.init();
  Get.put(dbProvider, permanent: true);

  final healthProvider = HealthProvider();
  Get.put(healthProvider, permanent: true);

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Standard iPhone X dimensions as base
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: Constants.appName,
          theme: AppTheme.lightTheme,
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
