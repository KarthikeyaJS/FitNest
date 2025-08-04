import 'package:flutter/material.dart';

class SurveyPage extends StatefulWidget {
  final bool isAdvanced; // Pass the selected option (Beginner or Advanced)

  const SurveyPage({super.key, required this.isAdvanced});

  @override
  // ignore: library_private_types_in_public_api
  _SurveyPageState createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  // List of survey questions for Beginner
  final List<String> beginnerQuestions = [
    "How many days a week do you plan to train?",
    "What is your preferred workout time?",
    "Do you have any prior fitness goals?",
  ];

  // List of survey questions for Advanced
  final List<String> advancedQuestions = [
    "How many years have you been training?",
    "What is your current workout routine?",
    "Do you follow any specific diet or nutrition plan?",
  ];

  @override
  Widget build(BuildContext context) {
    // Select questions based on user type (Beginner or Advanced)
    final questions = widget.isAdvanced ? advancedQuestions : beginnerQuestions;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue, // Adjusted AppBar color
        title: Text(
          widget.isAdvanced ? "Advanced Survey" : "Beginner Survey",
          style: const TextStyle(
            fontFamily: "Bebas",
            fontSize: 22,
            letterSpacing: 2,
            color: Colors.white,
          ),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: questions.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    questions[index],
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    style: const TextStyle(
                        color: Colors.white), // Text color to match theme
                    decoration: InputDecoration(
                      hintText: "Enter your answer",
                      hintStyle: const TextStyle(
                          color: Colors.white54), // Lighter hint text
                      filled: true,
                      fillColor: Colors.white
                          .withOpacity(0.2), // Slightly transparent background
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                            const BorderSide(color: Colors.white, width: 1),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Handle form submission (e.g., save responses, navigate to next screen)
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Survey submitted!")),
          );
        },
        backgroundColor: Colors.blue, // Button color to match theme
        child: const Icon(Icons.send, color: Colors.white),
      ),
    );
  }
}
