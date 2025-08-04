import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:workout/pages/day_exercise.dart';
import 'package:workout/pages/exercise_page.dart';
import 'package:workout/pages/profile_page.dart';
import 'package:workout/services/users/user_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userName = "Loading...";
  String? numberOfDays;
  String userId = '';
  final userService = UserService();
  int? days;

  @override
  void initState() {
    super.initState();
    _fetchUserName();
    _fetchNumberOfDays();
  }

  Future<void> _fetchNumberOfDays() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        final snapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .get();
        setState(() {
          numberOfDays = snapshot.data()?['selectedDays'] ?? 0;
        });
        if (numberOfDays != null) {
          // Remove the " Days" part and parse the number
          days = int.tryParse(numberOfDays!.split(' ').first);
          // days = 4;
        }

        print(days);

        print(numberOfDays);
        print(userId);
      }
    } catch (e) {
      print("Error fetching number of days: $e");
    }
  }

  Future<void> _fetchUserName() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        final fetchedName = await userService.getUserName(userId);
        setState(() {
          userName = fetchedName;
        });
      } else {
        setState(() {
          userName = "User not logged in";
        });
      }
    } catch (e) {
      setState(() {
        userName = "Error fetching name";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1A29),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 49, 114),
        title: const Text(
          'FitNest',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 35,
              letterSpacing: 1.8),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        UserProfilePage()), // Replace with your UserProfilePage widget
              );
            },
            icon: const Icon(Icons.person),
            color: Colors.white,
          ),
          // IconButton(
          //   onPressed: () {},
          //   icon: const Icon(Icons.change_circle_outlined),
          //   color: Colors.white,
          // ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.logout),
            color: Colors.white,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Welcome, $userName! ",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildTopPickCard(
                    "Bodyweight\nExercises", "assets/img/bodyweight.jpg"),
                _buildTopPickCard("Pilates", "assets/img/pilates.jpg"),
                _buildTopPickCard("Cardio \nWorkouts", "assets/img/cardio.jpg"),
                _buildTopPickCard("HIIT", "assets/img/hiit.jpg"),
                _buildTopPickCard(
                    "Stretching & \nFlexibility", "assets/img/stretch.jpg"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (days == 2) ...[
            _buildTrainingPlanCard(
              title: "DAY 1: Upper Body",
              subtitle: "Push your limits and build upper body strength",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Upper Body',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 2: Lower Body",
              subtitle: "Push your limits and build lower body strength",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Chest and Triceps',
                    ), // Replace with your page
                  ),
                );
              },
            ),
          ] else if (days == 4) ...[
            _buildTrainingPlanCard(
              title: "DAY 1: Chest & Triceps",
              subtitle: "Push your limits and build upper body strength",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Chest and Triceps',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 2: Back & Biceps",
              subtitle: "Improve posture and build pulling strength",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Back & Biceps',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 3: Shoulders & Arms",
              subtitle: "Build defined shoulders and toned arms",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Shoulders & Arms',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 4: Legs & Glutes",
              subtitle: "Sculpt strong legs and powerful glutes",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Legs & Glutes',
                    ), // Replace with your page
                  ),
                );
              },
            ),
          ] else ...[
            _buildTrainingPlanCard(
              title: "DAY 1: Chest & Triceps",
              subtitle: "Push your limits and build upper body strength",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Chest and Triceps',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 2: Legs & Glutes",
              subtitle: "Sculpt strong legs and powerful glutes",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Legs & Glutes',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 3: Core",
              subtitle: "Strengthen your center for better balance and posture",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Core',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 4: Back & Biceps",
              subtitle: "Improve posture and build pulling strength",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Back & Biceps',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 5: Shoulders & Arms",
              subtitle: "Build defined shoulders and toned arms",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Shoulders & Arms',
                    ), // Replace with your page
                  ),
                );
              },
            ),
            _buildTrainingPlanCard(
              title: "DAY 6: Full Body (HIIT)",
              subtitle: "Elevate your heart rate and torch calories",
              duration: "45 minutes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DayExercise(
                      category: 'Full Body (HIIT)',
                    ), // Replace with your page
                  ),
                );
              },
            ),
          ]

          // _buildStartTrainingCard(),
        ],
      ),
    );
  }

  Widget _buildTopPickCard(String title, String imagePath) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExerciseDetailsPage(
              category: title,
            ),
          ),
        );
      },
      child: Container(
        height: 200,
        width: 200,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  shadows: [
                    Shadow(
                      blurRadius: 4,
                      color: Colors.black,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrainingPlanCard({
    required String title,
    required String subtitle,
    required String duration,
    required VoidCallback onTap, // Callback for navigation
    Color backgroundColor = const Color.fromARGB(255, 43, 85, 237),
    Color borderColor = Colors.white54,
    Color titleColor = Colors.white,
    Color subtitleColor = Colors.white70,
    Color durationTextColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap, // Handle navigation on tap
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: titleColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                color: subtitleColor,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor),
              ),
              child: Text(
                duration,
                style: TextStyle(
                  color: durationTextColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
