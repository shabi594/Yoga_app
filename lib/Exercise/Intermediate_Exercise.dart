import 'package:flutter/material.dart';
import '../Screen/GetReadyScreen.dart';

class IntermediateExercise extends StatefulWidget {
  const IntermediateExercise({super.key});

  @override
  State<IntermediateExercise> createState() => _IntermediateExerciseState();
}

class _IntermediateExerciseState extends State<IntermediateExercise> {
  final List<Map<String, dynamic>> exercises = [
    {
      "name": "Warrior |||",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic1.png",
      "description": "A standing balance pose that strengthens the legs, core, and back muscles.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Revolved Bird of Paradise",
      "level": "Intermediate",
      "duration": 20,
      "image": "Intermediate Exercise/interpic2.png",
      "description": "A twisting version that enhances spine flexibility and challenges balance.",
      "category": "Yoga",
      "moods": ["calm"]
    },

    {
      "name": "Standing FireFly",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic3.png",
      "description": "A standing pose that stretches your legs and back, and helps improve your balance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Standing Half Bound Lotus Forward Bond",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic4.png",
      "description": "Combines hip opening with balance and forward bending.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Gorilla",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic5.png",
      "description": "A deep forward bend stretching hamstrings and wrists.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Half Moon",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic6.png",
      "description": "Balances the body while twisting and strengthening the core.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Standing Splits",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic7.png",
      "description": "Opens the hamstrings and hips while improving balance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Standing Bow",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic8.png",
      "description": "Strengthens the legs and back while improving balance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Revolved Triangle",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic9.png",
      "description": "A twisting pose that stretches your legs, hips, and spine while improving balance and digestion.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Bird of Paradise",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic10.png",
      "description": "A standing balance pose that stretches the legs and opens the shoulders.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Both Foot Behind the Head",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic11.png",
      "description": "An advanced hip-opening pose requiring flexibility and patience.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Seated Forward Bend |",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic12.png",
      "description": "Deep hamstring stretch in a seated forward fold.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Intermediate Exercise"),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'images/pic.jfif',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final exercise = exercises[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        exercise['image'],
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      exercise['name'],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      exercise['description'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GetReadyScreen(exercise: exercise),
                        ),
                      );
                    },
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
