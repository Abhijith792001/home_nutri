import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutri_cal/core/theme/app_colors.dart';
import 'package:nutri_cal/modules/dashboard/controllers/dashboard_controller.dart';

class CaloriesCard extends GetView<DashboardController> {
  const CaloriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.0.w),
        child: Obx(() {
          double progress =
              controller.caloriesConsumed.value / controller.calorieGoal.value;
          if (progress > 1.0) progress = 1.0;

          bool isOver =
              controller.caloriesConsumed.value > controller.calorieGoal.value;

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calories',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '${controller.caloriesConsumed.value}',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: isOver ? AppColors.error : AppColors.textPrimary,
                        fontSize: 32.sp,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'of ${controller.calorieGoal.value} kcal',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 80.w,
                height: 80.w,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 10.w,
                      backgroundColor: AppColors.background,
                      color: isOver ? AppColors.error : AppColors.accent,
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Icon(
                        Icons.local_fire_department,
                        color: isOver ? AppColors.error : AppColors.accent,
                        size: 32.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
