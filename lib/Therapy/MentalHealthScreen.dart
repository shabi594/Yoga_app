import 'package:flutter/material.dart';
import '../Screen/GetReadyScreen.dart';

class MentalHealthScreen extends StatefulWidget {
  const MentalHealthScreen({super.key});

  @override
  State<MentalHealthScreen> createState() => _MentalHealthScreenState();
}

class _MentalHealthScreenState extends State<MentalHealthScreen> {
  final List<Map<String, dynamic>> exercises = [
    // 🌧️ Depression
    {
      "name": "Tree",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic 10.png",
      "description": "Promotes inner balance and grounding, helping stabilize mood and increase focus.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Star",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic12.png",
      "description": "Opens up the body and uplifts energy, helping to reduce feelings of low mood or lethargy.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Warrior III",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic1.png",
      "description": "Builds confidence and strength, improving body posture and mental resilience.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },

    // 🔵 Stress
    {
      "name": "Triangle",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic11.png",
      "description": "Relieves tension in the shoulders and back while calming the mind through breath.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Seated Forward Bend |",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic12.png",
      "description": "Releases stress from the spine and hamstrings, promoting inner calm and stillness.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Plank",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic11.png",
      "description": "Activates core muscles while focusing the mind, reducing mental clutter and stress.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },

    // 🔴 Anxiety
    {
      "name": "Tree",
      "level": "Beginner",
      "duration": 30,
      "image": "Beginner Exercise/pic 10.png",
      "description": "Encourages grounding and calm through slow, steady balance and breathing.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Half Moon",
      "level": "Intermediate",
      "duration": 30,
      "image": "Intermediate Exercise/interpic6.png",
      "description": "Improves focus and body awareness, reducing anxious thoughts through movement.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Low Pushup",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic12.png",
      "description": "Challenges the body with control and breath, helping manage racing thoughts and tension.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expert Exercise"),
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
