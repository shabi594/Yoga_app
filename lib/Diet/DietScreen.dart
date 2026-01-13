import 'package:flutter/material.dart';
import 'ApiModel.dart';
import 'DayDatailScreen.dart';
import 'DietModel.dart';

void main() => runApp(DietApp());

class DietApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      appBar: AppBar(title: Text('Diet Plan Generator')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : ListView(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Weight (kg)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                    val!.isEmpty ? 'Enter weight' : null,
                    onSaved: (val) => weight = double.parse(val!),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Target Weight (kg)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                    val!.isEmpty ? 'Enter target weight' : null,
                    onSaved: (val) => targetWeight = double.parse(val!),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Height (feet)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                    val!.isEmpty ? 'Enter height' : null,
                    onSaved: (val) => heightFeet = int.parse(val!),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Age',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (val) => val!.isEmpty ? 'Enter age' : null,
                    onSaved: (val) => age = int.parse(val!),
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: gender,
                    items: ['male', 'female'].map((g) {
                      return DropdownMenuItem(
                        value: g,
                        child: Text(g),
                      );
                    }).toList(),
                    onChanged: (val) =>
                        setState(() => gender = val!),
                    decoration: InputDecoration(
                      labelText: 'Gender',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: generateDietPlan,
                    child: Text('Generate Diet Plan'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            if (dietPlansByDay.isNotEmpty)
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: dietPlansByDay.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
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
                    child: Card(
                      color: Colors.blue[50],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Day ${index + 1}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
