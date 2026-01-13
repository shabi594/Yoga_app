import 'package:flutter/material.dart';
import '../Screen/GetReadyScreen.dart';

class BeginnerExercise extends StatefulWidget {
  const BeginnerExercise({super.key});

  @override
  State<BeginnerExercise> createState() => _BeginnerExerciseState();
}

class _BeginnerExerciseState extends State<BeginnerExercise> {
  final List<Map<String, dynamic>> exercises = [
    {
      "name": "Big toe",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic 1.png",
      "description": "A forward bend pose that stretches the hamstrings and calms the mind.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Chair",
      "level": "Beginner",
      "duration": 20,
      "image": "Beginner Exercise/pic 2.png",
      "description": "Strengthens the thighs, calves, and spine while building stamina.",
      "category": "Yoga",
      "moods": ["calm"]
    },

    {
      "name": "Crescent Lunge",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic 3.png",
      "description": "Opens the hips, stretches the legs, and improves balance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Crescent Lunge on Knee",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic4.png",
      "description": "A gentle lunge that stretches hips, quads, and groin while improving posture.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Crescent Moon",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic5.png",
      "description": "A balancing pose that strengthens the legs and stretches the torso and spine.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Eagle",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic6.png",
      "description": "Enhances balance and flexibility while opening the shoulders, hips, and thighs.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Standing FireFly",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic7.png",
      "description": "Calms the brain, relieves stress, and stretches the hamstrings and calves.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Goddess",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic8.png",
      "description": "Opens the hips, strengthens the thighs and glutes, and builds endurance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Half Moon",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic9.png",
      "description": "Improves balance, strengthens the legs, and stretches the torso and spine.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Tree",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic 10.png",
      "description": "Improves balance and strengthens the legs while calming the mind.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Triangle",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic11.png",
      "description": "Strengthens the legs, stretches the hips, and opens the chest and shoulders..",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Star",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic12.png",
      "description": "Expands the body outward, stretches the arms and legs, and improves posture.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Beginners Exercise"),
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
