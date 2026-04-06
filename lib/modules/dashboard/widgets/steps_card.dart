import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutri_cal/core/theme/app_colors.dart';
import 'package:nutri_cal/modules/dashboard/controllers/dashboard_controller.dart';

class StepsCard extends GetView<DashboardController> {
  const StepsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.0.w),
        child: Obx(() {
          double progress = controller.todaySteps.value / controller.stepGoal.value;
          if (progress > 1.0) progress = 1.0;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(Icons.directions_walk, color: AppColors.stepsAccent, size: 24.sp),
                        SizedBox(width: 8.w),
                        Flexible(
                          child: Text(
                            'Steps',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                      '${controller.todaySteps.value} / ${controller.stepGoal.value}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14.sp),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 12.h,
                  backgroundColor: AppColors.background,
                  color: AppColors.stepsAccent,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
