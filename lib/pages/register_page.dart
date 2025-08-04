import 'package:flutter/material.dart';
import 'package:workout/components/my_buttoon.dart';
import 'package:workout/components/my_textfield.dart';
import 'package:workout/pages/about_page.dart';
import 'package:workout/pages/login_page.dart';
import 'package:workout/services/auth/auth_service.dart';
import 'package:workout/services/users/user_service.dart';

// ignore: must_be_immutable
class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _confirmPwController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  String? _selectedGender;

  RegisterPage({super.key});

  // Register method
  void register(BuildContext context) async {
    final auth = AuthService();
    final userService = UserService();

    // Check if passwords match
    if (_pwController.text == _confirmPwController.text) {
      try {
        // Register the user with Firebase Authentication
        final user = await auth.signUpWithEmailPassword(
          _emailController.text,
          _pwController.text,
        );

        // Store additional user data in Firestore
        await userService.storeUserData(
          userId: user.user!.uid,
          name: _nameController.text,
          age: _ageController.text,
          gender: _selectedGender ?? "Not Specified",
          email: _emailController.text,
        );

        // Show success dialog
        showDialog(
          // ignore: use_build_context_synchronously
          context: context,
          builder: (context) => const AlertDialog(
            backgroundColor: Color.fromARGB(255, 1, 76, 180),
            title: Text(
              "Registration Successful",
              style:
                  TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
            ),
            content: Text(
              "You have successfully registered.",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        );

        // Navigate to AboutPage after 2 seconds
        Future.delayed(const Duration(seconds: 2), () {
          // ignore: use_build_context_synchronously
          Navigator.pop(context); // Close dialog
          Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(
              builder: (context) => const AboutView(),
            ),
          );
        });
      } catch (e) {
        // Show error message
        showDialog(
          // ignore: use_build_context_synchronously
          context: context,
          builder: (context) => AlertDialog(
            title: Text(
              e.toString(),
              style: const TextStyle(
                  color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }
    } else {
      // Show password mismatch error
      showDialog(
        context: context,
        builder: (context) => const AlertDialog(
          title: Text("Passwords don't match",
              style: TextStyle(color: Colors.red)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF0F1A29),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 60, 0, 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.fitness_center,
                      size: 80, color: Color(0xFF1E3A5F)),
                  const SizedBox(height: 30),
                  const Text(
                    "Let's create an account for you",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 30),
                  MyTextField(
                    hintText: "Full Name",
                    obscureText: false,
                    controller: _nameController,
                  ),
                  const SizedBox(height: 15),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                    ),
                    hint: const Text(
                      "Select Gender",
                      style: TextStyle(color: Colors.black),
                    ),
                    value: _selectedGender,
                    onChanged: (value) => _selectedGender = value,
                    items: const [
                      DropdownMenuItem(
                        value: "Male",
                        child: Text("Male"),
                      ),
                      DropdownMenuItem(
                        value: "Female",
                        child: Text("Female"),
                      ),
                      DropdownMenuItem(
                        value: "Other",
                        child: Text("Other"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  MyTextField(
                    hintText: "Age",
                    obscureText: false,
                    controller: _ageController,
                  ),
                  const SizedBox(height: 15),
                  MyTextField(
                    hintText: "Email",
                    obscureText: false,
                    controller: _emailController,
                  ),
                  const SizedBox(height: 15),
                  MyTextField(
                    hintText: "Password",
                    obscureText: true,
                    controller: _pwController,
                  ),
                  const SizedBox(height: 15),
                  MyTextField(
                    hintText: "Confirm Password",
                    obscureText: true,
                    controller: _confirmPwController,
                  ),
                  const SizedBox(height: 30),
                  MyButton(
                    text: "Register",
                    onTap: () => register(context),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(color: Colors.grey),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(onTap: () {}),
                            ),
                          );
                        },
                        child: const Text(
                          "Login Now",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
