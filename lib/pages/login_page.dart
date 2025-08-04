import 'package:flutter/material.dart';
import 'package:workout/components/my_buttoon.dart';
import 'package:workout/components/my_textfield.dart';
import 'package:workout/pages/register_page.dart';
import 'package:workout/services/auth/auth_service.dart';
import 'package:workout/pages/home_page.dart'; // Import your HomePage

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  // Login method
  void login(BuildContext context) async {
    final authService = AuthService();
    try {
      // Attempt to sign in with the entered email and password
      await authService.signInWithEmailPassword(
          _emailController.text, _pwController.text);

      // Navigate to HomePage on successful login
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(), // Navigate to the home page
        ),
      );
    } catch (e) {
      // Show error message if login fails
      showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (context) => AlertDialog(
          title: const Text(
            "Login Error",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),
          content: Text(
            e.toString(),
            style: const TextStyle(color: Colors.black87),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "OK",
                style: TextStyle(color: Colors.blueAccent),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1A29), // Dark background
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo
            const Icon(
              Icons.fitness_center,
              size: 80,
              // color: Color(0xFF1E3A5F),
              color: Colors.white,
            ),
            const SizedBox(height: 30),
            // Welcome message
            const Text(
              "Welcome Back,\nTrain Stronger, Live Better!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 30),
            // Email field
            MyTextField(
              hintText: "Email",
              obscureText: false,
              controller: _emailController,
            ),
            const SizedBox(height: 15),
            // Password field
            MyTextField(
              hintText: "Password",
              obscureText: true,
              controller: _pwController,
            ),
            const SizedBox(height: 30),
            // Login button
            MyButton(
              text: "Login",
              onTap: () => login(context),
            ),
            const SizedBox(height: 20),
            // Register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Not a member? ",
                  style: TextStyle(color: Colors.grey),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate to RegisterPage when "Register Now" is clicked
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegisterPage(),
                      ),
                    );
                  },
                  child: const Text(
                    "Register Now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Accent color
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
