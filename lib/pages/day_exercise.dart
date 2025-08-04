import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:workout/pages/youtube_video.dart';

class DayExercise extends StatelessWidget {
  final String category;

  DayExercise({super.key, required this.category});

  final Map<String, List<Map<String, String>>> exercisesByCategory = {
    "Upper Body": [
      {
        "name": "Push-ups",
        "details": "3 sets of 5-6 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Pike Push-ups",
        "details": "30 seconds per side",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Tricep Dips",
        "details": "3 sets of 5-6 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Plank to Shoulder Tap",
        "details": "30 seconds per side",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Superman Raises",
        "details": "3 sets of 5-6 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Arm Circles",
        "details": "30 seconds per side",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Reverse Plank Pulls",
        "details": "3 sets of 5-6 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
    ],
    "Chest and Triceps": [
      {
        "name": "Push-ups",
        "details": "3 sets of 5-6 reps",
        "imagePath": "assets/img/bodyweight.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Tricep Dips",
        "details": "3 sets of 8 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink":
            "https://www.youtube.com/watch?v=89_spgcdQlw&pp=ygULdHJpY2VwIGRpcHM%3D"
      },
      {
        "name": "Wide Push-ups",
        "details": "3 sets of 5-6 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Close-Grip Push-ups",
        "details": "3 sets of 8 reps",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
      {
        "name": "Chest Stretch",
        "details": "30 seconds per side",
        "imagePath": "assets/img/pilates.jpg",
        "youtubeLink": "https://www.youtube.com/watch?v=i9sTjhN4Z3M"
      },
    ],
    // Add other categories similarly
  };

  @override
  Widget build(BuildContext context) {
    final exercises = exercisesByCategory[category] ??
        [
          {"name": "No exercises found", "details": "", "imagePath": " "}
        ];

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
          final exercise = exercises[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            color: const Color.fromARGB(255, 43, 85, 237),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(exercise["imagePath"]!),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withOpacity(0.3),
                        BlendMode.darken,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      exercise["name"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      exercise["details"]!,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                    onTap: () {},
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.timer, color: Colors.white),
                          onPressed: () => _startExerciseTimer(context),
                          iconSize: 40,
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_forward_ios,
                              color: Colors.white),
                          // padding: Padding(padding: ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => YouTubeVideoPage(
                                  videoUrl: exercise["youtubeLink"]!,
                                  type: exercise["name"]!,
                                ),
                              ),
                            );
                          },
                          iconSize: 40,
                        )
                      ],
                    ),
                  ),
                ),
              ],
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
              completed
                  ? Image.asset('assets/img/tick.jpg')
                  : Image.asset('assets/img/cross.jpg'),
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
