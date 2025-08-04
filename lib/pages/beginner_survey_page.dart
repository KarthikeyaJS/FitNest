import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:workout/pages/login_page.dart';

class BeginnerSurveyPage extends StatefulWidget {
  const BeginnerSurveyPage({super.key});

  @override
  State<BeginnerSurveyPage> createState() => _BeginnerSurveyPageState();
}

class _BeginnerSurveyPageState extends State<BeginnerSurveyPage> {
  // Dropdown values
  String? selectedDays;
  String? selectedPreference;

  // Gym Experience Buttons state
  int selectedWorkoutPlace =
      0; // 0 for Less than 8 months, 1 for More than 8 months

  // BMI Inputs
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  double? bmi;
  String bmiStatus = "";
  final String userId = FirebaseAuth.instance.currentUser!.uid;

  // BMI Calculation
  void calculateBMI() {
    final height = double.tryParse(heightController.text);
    final weight = double.tryParse(weightController.text);

    if (height != null && weight != null && height > 0) {
      final heightInMeters = height / 100;
      bmi = weight / (heightInMeters * heightInMeters);

      // Determine BMI Status
      if (bmi! < 18.5) {
        bmiStatus = "Underweight";
      } else if (bmi! >= 18.5 && bmi! <= 24.9) {
        bmiStatus = "Normal weight";
      } else if (bmi! >= 25 && bmi! <= 29.9) {
        bmiStatus = "Overweight";
      } else {
        bmiStatus = "Obese";
      }
    } else {
      bmi = null;
      bmiStatus = "Invalid input";
    }
    setState(() {});
  }

  // Show a success dialog
  // void showSuccessDialog() {
  //   showDialog(
  //     context: context,
  //     barrierDismissible:
  //         false, // Prevent dismissing the dialog by tapping outside
  //     builder: (context) {
  //       return const AlertDialog(
  //         backgroundColor: Color.fromARGB(255, 1, 76, 180),
  //         title: Text(
  //           'Successfully Submitted!',
  //           style: TextStyle(color: Colors.white),
  //         ),
  //         content: Text(
  //           'Your information has been recorded.',
  //           style: TextStyle(color: Colors.white),
  //         ),
  //       );
  //     },
  //   );

  //   // Wait for 2 seconds and then navigate to the login page
  //   Future.delayed(const Duration(seconds: 2), () {
  //     // ignore: use_build_context_synchronously
  //     Navigator.pushReplacementNamed(context, '/login');
  //   });
  // }

// Show a success dialog and save data to Firestore
  void showSuccessDialog() async {
    try {
      // Save data to Firestore (store under a "surveys" collection)
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'height': heightController.text,
        'weight': weightController.text,
        'selectedDays': selectedDays,
        'selectedPreference': selectedPreference,
        'workoutPlace': selectedWorkoutPlace == 0 ? 'Home' : 'Gym',
        'bmi': bmi?.toStringAsFixed(1),
        'bmiStatus': bmiStatus,
      });

      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const AlertDialog(
            backgroundColor: Color.fromARGB(255, 1, 76, 180),
            title: Text(
              'Successfully Submitted!',
              style: TextStyle(color: Colors.white),
            ),
            content: Text(
              'Your information has been recorded.',
              style: TextStyle(color: Colors.white),
            ),
          );
        },
      );

      // Wait for 2 seconds and then navigate to the login page
      Future.delayed(const Duration(seconds: 2), () {
        // ignore: use_build_context_synchronously
        if (mounted) {
          // Check if the widget is still mounted
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(onTap: () {}),
            ),
          );
        }
      });
    } catch (e) {
      // Handle any errors that occur during data submission
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("An error occurred while saving data.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Let\'s get to know you better',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Basic Details",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            // Height Input
            buildTextInputField(
              label: "Enter Your Height (cm)",
              controller: heightController,
              onChanged: (_) => calculateBMI(),
            ),
            const SizedBox(height: 20),
            // Weight Input
            buildTextInputField(
              label: "Enter Your Weight (kg)",
              controller: weightController,
              onChanged: (_) => calculateBMI(),
            ),
            const SizedBox(height: 20),
            // BMI Result
            if (bmi != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your BMI: ${bmi!.toStringAsFixed(1)}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Status: $bmiStatus",
                    style: TextStyle(
                      fontSize: 18,
                      color: bmiStatus == "Normal weight"
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                ],
              )
            else
              const Text(
                "Please enter valid height and weight to calculate BMI.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            const Text(
              "Workout Place",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            // Home and Gym Buttons
            Row(
              children: [
                buildOptionButton(
                  label: "Home",
                  isSelected: selectedWorkoutPlace == 0,
                  onTap: () => setState(() {
                    selectedWorkoutPlace = 0;
                  }),
                ),
                const SizedBox(width: 10),
                buildOptionButton(
                  label: "Gym",
                  isSelected: selectedWorkoutPlace == 1,
                  onTap: () => setState(() {
                    selectedWorkoutPlace = 1;
                  }),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Workout Preferences",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            // Number of Days Dropdown
            buildDropdown(
              title: "How many days can you work out?",
              value: selectedDays,
              items: ["2 Days", "4 Days", "5 Days", "7 Days"],
              onChanged: (value) => setState(() {
                selectedDays = value;
              }),
            ),
            const SizedBox(height: 20),
            // Indoor or Outdoor Dropdown
            buildDropdown(
              title: "Do you prefer Indoor or Outdoor workouts?",
              value: selectedPreference,
              items: ["Indoor", "Outdoor"],
              onChanged: (value) => setState(() {
                selectedPreference = value;
              }),
            ),
            const SizedBox(height: 30),
            // Submit Button
            Center(
              child: GestureDetector(
                onTap: () {
                  if (heightController.text.isNotEmpty &&
                      weightController.text.isNotEmpty &&
                      selectedDays != null &&
                      selectedPreference != null) {
                    // Show success dialog and navigate after delay
                    showSuccessDialog();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill in all the fields!"),
                      ),
                    );
                  }
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Submit",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build Dropdown Widget
  Widget buildDropdown({
    required String title,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: value,
          items: items
              .map((item) => DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  ))
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.2),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.white),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.blue),
            ),
          ),
          dropdownColor: Colors.black,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  // Build Option Button Widget
  Widget buildOptionButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        width: 150,
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
          ),
        ),
      ),
    );
  }

  // Build Text Input Field Widget
  Widget buildTextInputField({
    required String label,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.2),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.white),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.blue),
            ),
          ),
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
