import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nutri_cal/data/models/food_entry.dart';
import 'package:nutri_cal/data/providers/hive_db_provider.dart';


class FoodLogController extends GetxController {
  final HiveDbProvider dbProvider = Get.find<HiveDbProvider>();
  
  final nameController = TextEditingController();
  final caloriesController = TextEditingController();
  final quantityController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void onClose() {
    nameController.dispose();
    caloriesController.dispose();
    quantityController.dispose();
    super.onClose();
  }

  void saveFood() async {
    if (formKey.currentState!.validate()) {
      final name = nameController.text.trim();
      final calories = int.parse(caloriesController.text.trim());
      final quantity = double.parse(quantityController.text.trim());
      
      // Since uuid isn't added to pubspec, I'll generate a simple ID
      final id = DateTime.now().millisecondsSinceEpoch.toString();

      final entry = FoodEntry(
        id: id,
        name: name,
        calories: calories,
        quantity: quantity,
        timestamp: DateTime.now(),
      );

      await dbProvider.addFood(entry);
      Get.back();
      Get.snackbar('Success', 'Food logged successfully', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
