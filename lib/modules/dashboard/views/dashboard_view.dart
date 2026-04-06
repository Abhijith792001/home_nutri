import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutri_cal/core/theme/app_colors.dart';
import 'package:nutri_cal/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:nutri_cal/modules/dashboard/widgets/calories_card.dart';
import 'package:nutri_cal/modules/dashboard/widgets/charts_card.dart';
import 'package:nutri_cal/modules/dashboard/widgets/steps_card.dart';
import 'package:nutri_cal/modules/dashboard/widgets/water_card.dart';
import 'package:nutri_cal/routes/app_pages.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              'Today',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 14.sp),
            ),
            Text(
              DateFormat('MMMM d, yyyy').format(DateTime.now()),
              style: TextStyle(fontSize: 16.sp),
            ),
          ],
        ),
      ),
      body: Obx(() {
        var _ = controller.todayFoods.length; // Explicit list binding
        var __ = controller.isLoading.value; // Explicit boolean binding

        if (__) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () async {
            controller.refreshData();
          },
          child: ListView(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            children: [
              const CaloriesCard(),
              SizedBox(height: 8.h),
              const StepsCard(),
              SizedBox(height: 8.h),
              const WaterCard(),
              SizedBox(height: 8.h),
              const ChartsCard(),
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Food Log',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 22.sp,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Get.toNamed(
                          Routes.FOOD_LOG,
                        )?.then((_) => controller.refreshData());
                      },
                      icon: Icon(
                        Icons.add,
                        color: AppColors.accent,
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              _buildFoodList(context),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildFoodList(BuildContext context) {
    if (controller.todayFoods.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(20.0.w),
        child: Center(
          child: Text(
            'No food logged today.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontSize: 14.sp),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.todayFoods.length,
      itemBuilder: (context, index) {
        final food = controller.todayFoods[index];
        return Card(
          elevation: 0,
          color: AppColors.background,
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: const BorderSide(color: Colors.black12, width: 1),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.fastfood, color: AppColors.accent, size: 20.sp),
            ),
            title: Text(
              food.name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            ),
            subtitle: Text(
              '${food.quantity} serving(s)',
              style: TextStyle(fontSize: 14.sp),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${food.calories} kcal',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                    fontSize: 16.sp,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                    size: 20.sp,
                  ),
                  onPressed: () {
                    controller.deleteFood(food.id);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
