
import 'dart:async';
import 'package:flutter/material.dart';

class MeditationScreen extends StatefulWidget {
  @override
  _MeditationScreenState createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  int totalTime = 3 * 60;
  int remainingTime = 3 * 60;
  Timer? timer;
  bool isPaused = false;
  bool isStarted = false;

  final String imagePath = 'images/pics3.jpg';
  final String description =
      'Meditation is a powerful practice to calm the mind, reduce stress, and enhance mental clarity. '
      'Follow the steps below to begin your session.';

  final List<String> meditationGuide = [
    "1. Sit in a quiet, comfortable position.",
    "2. Close your eyes and relax your body.",
    "3. Focus on your natural breathing rhythm.",
    "4. If your mind wanders, gently bring it back to your breath.",
    "5. Stay present and peaceful until the timer ends.",
  ];

  int selectedMinutes = 3;

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    totalTime = selectedMinutes * 60;
    remainingTime = totalTime;
    isStarted = true;

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!isPaused && remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else if (remainingTime == 0) {
        timer.cancel();
        setState(() {
          isStarted = false;
        });
      }
    });
  }

  void togglePause() {
    setState(() {
      isPaused = !isPaused;
    });
  }

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meditation Session"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              formatTime(remainingTime),
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            if (!isStarted)
              Column(
                children: [
                  Text(
                    "Select Duration:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  DropdownButton<int>(
                    value: selectedMinutes,
                    items: [3, 5, 10]
                        .map((min) => DropdownMenuItem(
                      value: min,
                      child: Text("$min minutes"),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedMinutes = value!;
                      });
                    },
                  ),
                  SizedBox(height: 10),
                  ElevatedButton.icon(
                    icon: Icon(Icons.play_arrow),
                    label: Text("Start Meditation"),
                    onPressed: startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding:
                      EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: TextStyle(fontSize: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              )
            else
              ElevatedButton.icon(
                icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),
                label: Text(isPaused ? "Resume" : "Pause"),
                onPressed: togglePause,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding:
                  EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: TextStyle(fontSize: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            SizedBox(height: 30),
            Text(
              description,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 25),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "How to Meditate:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            ...meditationGuide.map((step) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle, size: 8, color: Colors.deepPurple),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
