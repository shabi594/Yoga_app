import 'package:flutter/material.dart';
import 'DietModel.dart';

class DayDetailScreen extends StatelessWidget {
  final int dayNumber;
  final List<DietPlan> meals;

  DayDetailScreen({required this.dayNumber, required this.meals});

  final List<String> mealLabels = ['Breakfast', 'Lunch', 'Dinner'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Day $dayNumber Meals')),
      body: ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  mealLabels[index],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                meal.imageUrl.isNotEmpty
                    ? Image.network(
                  'https://spoonacular.com/recipeImages/${meal.imageUrl}',
                  height: 200,
                  fit: BoxFit.cover,
                )
                    : Icon(Icons.fastfood, size: 100),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    meal.title,
                    style: TextStyle(fontSize: 18),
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
