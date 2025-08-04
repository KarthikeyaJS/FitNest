import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart'; // Add package for circular countdown timer

class YouTubeVideoPage extends StatefulWidget {
  final String videoUrl;
  final String type;

  const YouTubeVideoPage(
      {super.key, required this.videoUrl, required this.type});

  @override
  YouTubeVideoPageState createState() => YouTubeVideoPageState();
}

class YouTubeVideoPageState extends State<YouTubeVideoPage> {
  late YoutubePlayerController _controller;
  final CountDownController _countDownController = CountDownController();
  bool isTimerStarted = false;

  @override
  void initState() {
    super.initState();
    // Extract the YouTube video ID from the URL
    String videoId = YoutubePlayer.convertUrlToId(widget.videoUrl) ?? '';
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  void _startTimer() {
    setState(() {
      isTimerStarted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1A29),
      appBar: AppBar(
        title: Text(
          widget.type,
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
        backgroundColor: const Color.fromARGB(255, 3, 49, 114),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // YouTube player widget
            YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
            ),
            const SizedBox(height: 100),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 3, 49, 114),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  // Start Timer button
                  ElevatedButton(
                    onPressed: _startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Start Timer',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Perform the exercise as per the video provided. \n             Start the timer when you are ready.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Timer Display if the timer is started
                  if (isTimerStarted)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularCountDownTimer(
                          duration: 120,
                          initialDuration: 0,
                          controller: _countDownController,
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
                ],
              ),
            ),
          ],
        ),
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
