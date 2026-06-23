import 'package:flutter/material.dart';
import '../Screen/GetReadyScreen.dart';
import '../theme/app_theme.dart';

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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Beginners Exercise"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: AppColors.primary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'images/pic.jfif',
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: AppColors.cardOverlay,
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 18,
                    bottom: 16,
                    child: Text(
                      "12 gentle poses to get started",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final exercise = exercises[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: appCardDecoration(),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        exercise['image'],
                        height: 54,
                        width: 54,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      exercise['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        exercise['description'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.primary),
                    ),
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}