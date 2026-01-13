import 'dart:async';
import 'package:flutter/material.dart';

class ExerciseScreen extends StatefulWidget {
  final Map<String, dynamic> exercise;

  const ExerciseScreen({super.key, required this.exercise});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  late int remainingTime;
  Timer? timer;
  bool isPaused = false;

  @override
  void initState() {
    super.initState();
    remainingTime = widget.exercise['duration'];
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!isPaused) {
        if (remainingTime == 0) {
          timer.cancel();
          // Optional: Navigate or show completion message
        } else {
          setState(() {
            remainingTime--;
          });
        }
      }
    });
  }

  void togglePause() {
    setState(() {
      isPaused = !isPaused;
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.exercise['name'],
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              widget.exercise['image'],
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              '${remainingTime}s',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                widget.exercise['description'],
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              icon: Icon(
                isPaused ? Icons.play_arrow : Icons.pause,
                size: 28,
                color: Colors.white,
              ),
              label: Text(
                isPaused ? 'Resume' : 'Pause',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              onPressed: togglePause,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(horizontal: 35, vertical: 15),
              ),
            )
          ],
        ),
      ),
    );
  }
}
