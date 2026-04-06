import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutri_cal/core/theme/app_colors.dart';
import 'package:nutri_cal/modules/dashboard/controllers/dashboard_controller.dart';

class WaterCard extends GetView<DashboardController> {
  const WaterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.0.w),
        child: Obx(() {
          int consumed = controller.waterGlasses.value;
          int goal = controller.waterGoal.value;

          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.water_drop,
                          color: AppColors.waterAccent,
                          size: 24.sp,
                        ),
                        SizedBox(width: 8.w),
                        Flexible(
                          child: Text(
                            'Water',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Flexible(
                    child: Text(
                      '${consumed} / ${goal} glasses',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontSize: 14.sp),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: controller.removeWater,
                    icon: const Icon(Icons.remove_circle_outline),
                    color: AppColors.textSecondary,
                    iconSize: 32.sp,
                  ),
                  SizedBox(width: 24.w),
                  Text(
                    '${consumed}',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppColors.waterAccent,
                      fontSize: 32.sp,
                    ),
                  ),
                  SizedBox(width: 24.w),
                  IconButton(
                    onPressed: controller.addWater,
                    icon: const Icon(Icons.add_circle),
                    color: AppColors.waterAccent,
                    iconSize: 32.sp,
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}
