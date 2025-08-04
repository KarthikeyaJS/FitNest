import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:lottie/lottie.dart';

class ExerciseDetailsPage extends StatelessWidget {
  final String category;

  ExerciseDetailsPage({super.key, required this.category});

  final Map<String, List<String>> exercisesByCategory = {
    "Bodyweight\nExercises": [
      "Push-Ups",
      "Squats",
      "Lunges",
      "Plank",
      "Burpees"
    ],
    "Pilates": [
      "Roll Up",
      "Single-Leg Stretch",
      "Leg Circles",
      "Pilates Teaser",
      "The Saw"
    ],
    "Cardio \nWorkouts": [
      "Jumping Jacks",
      "High Knees",
      "Mountain Climbers",
      "Flying Kicks",
      "Skaters"
    ],
    "HIIT": [
      "Sprint Intervals",
      "Jump Squats",
      "Bicycle Crunches",
      "Push-Up Jumps",
      "Lateral Jumps"
    ],
    "Stretching & \nFlexibility": [
      "Hamstring Stretch",
      "Quad Stretch",
      "Cobra Pose",
      "Child's Pose",
      "Butterfly Stretch"
    ],
  };

  @override
  Widget build(BuildContext context) {
    final exercises = exercisesByCategory[category] ?? ["No exercises found"];

    return Scaffold(
      backgroundColor: const Color(0xFF0F1A29),
      appBar: AppBar(
        title: Text(
          category.replaceAll("\n", " "),
          style: const TextStyle(fontSize: 24, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 3, 49, 114),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            color: const Color.fromARGB(255, 43, 85, 237),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                exercises[index],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.timer, color: Colors.white),
                    onPressed: () => _startExerciseTimer(context),
                  ),
                  const Icon(Icons.arrow_forward_ios, color: Colors.white),
                ],
              ),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }

  void _startExerciseTimer(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: TimerWidget(),
        );
      },
    );
  }
}

class TimerWidget extends StatefulWidget {
  @override
  _TimerWidgetState createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  final CountDownController _controller = CountDownController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularCountDownTimer(
            duration: 120,
            initialDuration: 0,
            controller: _controller,
            width: MediaQuery.of(context).size.width * 0.6,
            height: MediaQuery.of(context).size.width * 0.6,
            ringColor: Colors.grey[300]!,
            fillColor: Colors.blue,
            backgroundColor: Colors.black,
            strokeWidth: 10.0,
            strokeCap: StrokeCap.round,
            textStyle: const TextStyle(
              fontSize: 50.0,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
            isTimerTextShown: true,
            autoStart: true,
            onComplete: () {
              Navigator.pop(context);
              _showCompletionDialog(context, completed: true);
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              _controller.pause();
              Navigator.pop(context);
              _showCompletionDialog(context, completed: false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
            child: const Text(
              "Cancel Timer",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          )
        ],
      ),
    );
  }

  void _showCompletionDialog(BuildContext context, {required bool completed}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Exercise Status",
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Show animated ticker or cross based on the completion status
              completed
                  ?
                  // ? Lottie.asset(
                  //     'assets/animations/green_tick.json',
                  //     width: 100,
                  //     height: 100,
                  //     repeat: false,
                  //   )
                  Image.asset('assets/img/tick.jpg')
                  : Image.asset('assets/img/cross.jpg'),
              // : Lottie.asset(
              //     'assets/animations/red_cross.json',
              //     width: 100,
              //     height: 100,
              //     repeat: false,
              //   ),
              const SizedBox(height: 16),
              Text(
                completed ? "Exercise Completed!" : "Exercise Not Completed!",
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
          backgroundColor: Colors.black,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "OK",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
