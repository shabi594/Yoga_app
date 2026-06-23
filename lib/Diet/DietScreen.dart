import 'package:flutter/material.dart';
import 'ApiModel.dart';
import 'DayDatailScreen.dart';
import 'DietModel.dart';
import '../theme/app_theme.dart';

class DietApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: DietScreen(),
    );
  }
}

class DietScreen extends StatefulWidget {
  @override
  _DietScreenState createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  final _formKey = GlobalKey<FormState>();
  double weight = 0;
  double targetWeight = 0;
  int heightFeet = 0;
  int age = 0;
  String gender = 'male';
  bool isLoading = false;
  List<List<DietPlan>> dietPlansByDay = [];

  Future<void> generateDietPlan() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        isLoading = true;
        dietPlansByDay = [];
      });

      try {
        for (int i = 0; i < 30; i++) {
          final plans = await ApiService.fetchDietPlan(
            weight: weight,
            targetWeight: targetWeight,
            heightFeet: heightFeet,
            age: age,
            gender: gender,
          );
          dietPlansByDay.add(plans);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Error: ${e.toString()}'),
        ));
      }

      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Diet Plan Generator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isLoading
            ? const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: AppColors.primary),
              SizedBox(height: 16),
              Text(
                "Crafting your 30-day plan...",
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
        )
            : ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: appCardDecoration(),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.restaurant_menu, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text(
                          "Tell us about yourself",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      style: const TextStyle(color: AppColors.textPrimary),
                      decoration: const InputDecoration(
                        labelText: 'Weight (kg)',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (val) =>
                      val!.isEmpty ? 'Enter weight' : null,
                      onSaved: (val) => weight = double.parse(val!),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      style: const TextStyle(color: AppColors.textPrimary),
                      decoration: const InputDecoration(
                        labelText: 'Target Weight (kg)',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (val) =>
                      val!.isEmpty ? 'Enter target weight' : null,
                      onSaved: (val) => targetWeight = double.parse(val!),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      style: const TextStyle(color: AppColors.textPrimary),
                      decoration: const InputDecoration(
                        labelText: 'Height (feet)',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (val) =>
                      val!.isEmpty ? 'Enter height' : null,
                      onSaved: (val) => heightFeet = int.parse(val!),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      style: const TextStyle(color: AppColors.textPrimary),
                      decoration: const InputDecoration(
                        labelText: 'Age',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (val) => val!.isEmpty ? 'Enter age' : null,
                      onSaved: (val) => age = int.parse(val!),
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      value: gender,
                      dropdownColor: AppColors.surfaceLight,
                      style: const TextStyle(color: AppColors.textPrimary),
                      items: ['male', 'female'].map((g) {
                        return DropdownMenuItem(
                          value: g,
                          child: Text(g),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => gender = val!),
                      decoration: const InputDecoration(
                        labelText: 'Gender',
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: generateDietPlan,
                        child: const Text('Generate Diet Plan'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (dietPlansByDay.isNotEmpty) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  "Your 30-Day Plan",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: dietPlansByDay.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DayDetailScreen(
                            dayNumber: index + 1,
                            meals: dietPlansByDay[index],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: appCardDecoration(radius: 14),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.calendar_today, color: AppColors.primary, size: 18),
                            const SizedBox(height: 6),
                            Text(
                              'Day ${index + 1}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}