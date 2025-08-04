import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Firebase Firestore import
import 'package:firebase_auth/firebase_auth.dart'; // Firebase Auth import
import 'beginner_survey_page.dart'; // Import BeginnerSurveyPage
import 'advanced_survey_page.dart'; // Import AdvancedSurveyPage

class AboutView extends StatefulWidget {
  const AboutView({super.key});

  @override
  State<AboutView> createState() => _AboutViewState();
}

class _AboutViewState extends State<AboutView> {
  // Manage the selected state: 0 for Beginner, 1 for Advanced
  int selectedOption = 0;

  // Get the current user's userId (assuming user is logged in)
  final user = FirebaseAuth.instance.currentUser;

  Future<void> _storeSelectionInFirestore() async {
    if (user != null) {
      // Get userId
      String userId = user!.uid;

      // Store the selected option in Firestore under the user's document
      await FirebaseFirestore.instance.collection('users').doc(userId).set({
        'fitness_level': selectedOption == 0 ? 'Beginner' : 'Pro',
      }, SetOptions(merge: true));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/img/download.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Overlay with opacity
          Container(
            color: Colors.black.withOpacity(0.7),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  // Title
                  const Padding(
                    padding: EdgeInsets.fromLTRB(0, 40, 0, 0),
                    child: Text(
                      'FITNEST',
                      style: TextStyle(
                        fontFamily: "Bebas",
                        fontSize: 75,
                        letterSpacing: 5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // About Section
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "About You",
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "We want to know more about you, follow the next \nsteps to complete the information.",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // Dynamic Options
                  Row(
                    children: [
                      OptionWidget(
                        onTap: () {
                          setState(() {
                            selectedOption = 0; // Select Beginner
                          });
                        },
                        state: "I'm a\nBeginner",
                        detail: "I have trained a few times",
                        enable: selectedOption == 0,
                      ),
                      const SizedBox(width: 10),
                      OptionWidget(
                        onTap: () {
                          setState(() {
                            selectedOption = 1; // Select Advanced
                          });
                        },
                        state: "I'm a \nPro",
                        detail: "I have trained a lot of times",
                        enable: selectedOption == 1,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Store the selection in Firestore before navigating
                          _storeSelectionInFirestore();

                          // Navigate to the appropriate page based on selectedOption
                          if (selectedOption == 0) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const BeginnerSurveyPage(),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const AdvancedSurveyPage(),
                              ),
                            );
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.blue,
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Next',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                              SizedBox(width: 5),
                              Icon(Icons.arrow_forward, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OptionWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String state;
  final String detail;
  final bool enable;

  const OptionWidget({
    super.key,
    required this.onTap,
    required this.state,
    required this.detail,
    required this.enable,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: enable ? Colors.blue : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              state,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: enable ? Colors.white : Colors.grey,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              detail,
              style: TextStyle(
                fontSize: 14,
                color: enable ? Colors.white : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
