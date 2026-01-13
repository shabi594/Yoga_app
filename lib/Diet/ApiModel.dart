import 'dart:convert';
import 'package:http/http.dart' as http;
import 'DietModel.dart';

class ApiService {
  static const String apiKey = 'd96ee5ddaa9e4d4dba5f44dbda4010d5';

  static Future<List<DietPlan>> fetchDietPlan({
    required double weight,
    required double targetWeight,
    required int heightFeet,
    required int age,
    required String gender,
  }) async {
    final int heightInCm = (heightFeet * 30.48).toInt();

    // Calculate BMR
    double bmr;
    if (gender == 'male') {
      bmr = 10 * weight + 6.25 * heightInCm - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * heightInCm - 5 * age - 161;
    }

    // Adjust calories
    double calorieAdjustment = (targetWeight - weight) * 15;
    int targetCalories = (bmr + calorieAdjustment).toInt();
    int safeCalories = targetCalories.clamp(1200, 3000);

    print('Target Calories: $safeCalories');

    final url = Uri.parse(
      'https://api.spoonacular.com/mealplanner/generate?timeFrame=day&targetCalories=$safeCalories&apiKey=$apiKey',
    );

    final response = await http.get(url);
    print('Status Code: ${response.statusCode}');
    print('Response: ${response.body}');

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final meals = data['meals'] as List;

      return meals.map((meal) => DietPlan.fromJson(meal)).toList();
    } else {
      final errorBody = json.decode(response.body);
      throw Exception('API Error: ${errorBody['message'] ?? 'Unknown error'}');
    }
  }
}
