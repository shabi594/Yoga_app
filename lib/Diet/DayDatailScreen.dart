import 'package:flutter/material.dart';
import 'DietModel.dart';
import '../theme/app_theme.dart';

class DayDetailScreen extends StatelessWidget {
  final int dayNumber;
  final List<DietPlan> meals;

  DayDetailScreen({required this.dayNumber, required this.meals});

  final List<String> mealLabels = ['Breakfast', 'Lunch', 'Dinner'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Day $dayNumber Meals')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: appCardDecoration(),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          index < mealLabels.length ? mealLabels[index] : 'Meal',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                meal.imageUrl.isNotEmpty
                    ? Image.network(
                  'https://spoonacular.com/recipeImages/${meal.imageUrl}',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                )
                    : Container(
                  height: 150,
                  width: double.infinity,
                  color: AppColors.surfaceLight,
                  child: const Icon(Icons.fastfood, size: 70, color: AppColors.textMuted),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    meal.title,
                    style: const TextStyle(fontSize: 17, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}