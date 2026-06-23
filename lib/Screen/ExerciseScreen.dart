import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ExerciseScreen extends StatefulWidget {
  final Map<String, dynamic> exercise;

  const ExerciseScreen({super.key, required this.exercise});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  late int remainingTime;
  late int totalDuration;
  Timer? timer;
  bool isPaused = false;

  @override
  void initState() {
    super.initState();
    remainingTime = widget.exercise['duration'];
    totalDuration = widget.exercise['duration'] == 0 ? 1 : widget.exercise['duration'];
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
    final progress = remainingTime / totalDuration;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          widget.exercise['name'],
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      widget.exercise['image'],
                      height: 280,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: AppColors.cardOverlay,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: CircularProgressIndicator(
                      value: progress.clamp(0, 1).toDouble(),
                      strokeWidth: 8,
                      backgroundColor: AppColors.border,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                  ),
                  Text(
                    '${remainingTime}s',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: appCardDecoration(),
                child: Text(
                  widget.exercise['description'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: AppColors.textSecondary, height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: Icon(
                isPaused ? Icons.play_arrow : Icons.pause,
                size: 26,
                color: Colors.black,
              ),
              label: Text(isPaused ? 'Resume' : 'Pause'),
              onPressed: togglePause,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}