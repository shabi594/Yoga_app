import 'package:flutter/material.dart';
import '../Screen/GetReadyScreen.dart';
import '../theme/app_theme.dart';

class ExpertExercise extends StatefulWidget {
  const ExpertExercise({super.key});

  @override
  State<ExpertExercise> createState() => _ExpertExerciseState();
}

class _ExpertExerciseState extends State<ExpertExercise> {
  final List<Map<String, dynamic>> exercises = [
    {
      "name": "Standing Foot Behind the head",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic1.png",
      "description": "Lifts one foot behind your head while standing; increases flexibility and balance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Standing Foot to Head",
      "level": "Expert",
      "duration": 20,
      "image": "Expert Exercise/Exppic2.png",
      "description": "Raises one foot straight up to the head while standing; improves hamstring flexibility and control.",
      "category": "Yoga",
      "moods": ["calm"]
    },

    {
      "name": "Standing Foot Behind the head Forward Bend",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic3.png",
      "description": "Foot stays behind your head as you bend forward; deep stretch for hips and back.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Archer,s",
      "level": "Intermediate",
      "duration": 30,
      "image": "Expert Exercise/Exppic4.png",
      "description": "Pulls one foot toward the face like drawing a bow; builds balance and hip flexibility.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Heron",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic5.png",
      "description": "Sit and extend one leg straight up holding the foot; stretches hamstrings and knees.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Chin Stand",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic6.png",
      "description": "Balance on your chin and hands with legs lifted overhead. Strengthens your arms, back, and improves body control.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Crane",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic7.png",
      "description": "Balances body on hands with knees on arms; builds core strength and arm balance.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "HandStand",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic8.png",
      "description": "Balance upside down on hands; strengthens arms, shoulders, and improves focus.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "FireFly",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic9.png",
      "description": "Hands balance body with legs stretched out to the sides; strengthens core and arms.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Pendent",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic10.png",
      "description": "Balances body off the ground using hands; works core and shoulder strength.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Plank",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic11.png",
      "description": "Body held straight like a board supported on hands and toes; strengthens core and arms.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
    {
      "name": "Low Pushup",
      "level": "Expert",
      "duration": 30,
      "image": "Expert Exercise/Exppic12.png",
      "description": "Low plank position; strengthens arms, chest, and core like a slow pushup.",
      "category": "Yoga",
      "moods": ["normal", "good"]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Expert Exercise"),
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
                      "Advanced poses for seasoned yogis",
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