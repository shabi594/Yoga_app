import 'package:flutter/material.dart';
import 'MentalHealthScreen.dart';
import 'MeditationScreen.dart';
import 'BreathingExerciseScreen.dart';

class Therapy extends StatefulWidget {
  const Therapy({super.key});

  @override
  State<Therapy> createState() => _TherapyState();
}

class _TherapyState extends State<Therapy> {

  final List<Map<String, dynamic>> therapyItems = [
    {
      'title': 'Breathing Exercise',
      'description': 'Breathing exercises to reduce stress and relax',
      'image': 'images/pics2.jfif',
      'screen': BreathingExerciseScreen(),
    },
    {
      'title': 'Meditation',
      'description': 'Relax and calm your mind with meditation sessions.',
      'image': 'images/pics3.jpg',
      'screen': MeditationScreen(),
    },
    {
      'title': 'Mental Health',
      'description': 'Yoga for anxiety and depression with simple sessions.',
      'image': 'images/pics.webp',
      'screen': MentalHealthScreen(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Text(
            "Therapy",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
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
              itemCount: therapyItems.length,
              itemBuilder: (context, index) {
                final item = therapyItems[index];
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
                        item['image'],
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      item['title'],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      item['description'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => item['screen'],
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
