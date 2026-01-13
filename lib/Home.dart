import 'package:flutter/material.dart';
import 'package:yoga_app/Diet/DietScreen.dart';
import 'package:yoga_app/Exercise/Beginner_Exercise.dart';
import 'package:yoga_app/Exercise/Expert_Exercise.dart';
import 'package:yoga_app/Exercise/Intermediate_Exercise.dart';

import 'Therapy/Therapy.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            "Yoga App",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border),
            onPressed: () {},
          ),
        ],
      ),

      body: homeScreen(),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if (index == 0) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Home()),
              );
          } else if (index == 1) {
              Navigator.push(
                 context,
                MaterialPageRoute(builder: (context) => Therapy()),
              );
          } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DietScreen()),
              );
          }
        },
        selectedItemColor: Colors.blueAccent,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.self_improvement),
            label: "Therapy",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Diet",
          ),
        ],
      ),
    );
  }

  Widget homeScreen() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              "Yoga is the journey of the self, through the self, to the self. – Bhagavad Gita",
              style: TextStyle(fontSize: 17),
              textAlign: TextAlign.left,
            ),
          ),
          SizedBox(height: 20),

          // Beginner Exercise Navigation
          imageWithText(
            imagePath: "images/pic1.jpg",
            label: "Beginner Exercise",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BeginnerExercise()),
              );
            },
          ),

          imageWithText(
            imagePath: "images/pic2.jpg",
            label: "Intermediate Exercise",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => IntermediateExercise()),
              );
            },
          ),

          imageWithText(
            imagePath: "images/pic3.jpg",
            label: "Expert Exercise",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ExpertExercise()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget imageWithText({
    required String imagePath,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                imagePath,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 20,
              bottom: 20,
              child: Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    const Shadow(blurRadius: 10.0, color: Colors.white, offset: Offset(0, 0)),
                    Shadow(blurRadius: 20.0, color: Colors.white.withOpacity(0.7), offset: Offset(0, 0)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
