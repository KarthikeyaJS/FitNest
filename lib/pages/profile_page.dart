import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:workout/services/users/user_service.dart'; // For fitness charts

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  _UserProfilePageState createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  User? user;
  String userName = "";
  String userEmail = "";
  String userAge = "";
  String userGender = "";
  final userService = UserService();

  // Fetch user details from Firestore
  Future<void> _fetchUserDetails() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        final userId = currentUser.uid;
        // Fetch the user name from Firestore
        final fetchedName = await userService.getUserName(userId);
        final userDoc = await userService.getUserData(userId);

        setState(() {
          user = currentUser; // Store the current user
          userName = fetchedName;
          userEmail = userDoc['email'] ?? 'Not available';
          userAge = userDoc['age'] ?? 'Not available';
          userGender = userDoc['gender'] ?? 'Not available';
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
  void initState() {
    super.initState();
    _fetchUserDetails(); // Fetch user details on init
  }

  @override
  Widget build(BuildContext context) {
    // Check if user data is fetched
    if (user == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            '$userName Profile',
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF0F1A29),
        ),
        body: const Center(
            child: CircularProgressIndicator()), // Show loading spinner
      );
    }

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          'Profile Page',
        ),
        backgroundColor: const Color(0xFF0F1A29),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile Header
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(
                          'assets/img/about.jpg'), // Placeholder image
                    ),
                    const SizedBox(height: 10),
                    Text(
                      userName, // Display name from Firestore
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      'Fitness Beginner',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // User Details Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('User Details',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const Divider(),
                      ListTile(
                        leading:
                            const Icon(Icons.email, color: Colors.deepPurple),
                        title: const Text('Email'),
                        subtitle:
                            Text(userEmail), // Display email from Firestore
                      ),
                      //   ListTile(
                      //     leading: Icon(Icons.phone, color: Colors.deepPurple),
                      //     title: Text('Phone'),
                      //     subtitle: Text(user!.phoneNumber ?? 'Not available'),
                      //   ),
                      ListTile(
                        leading: const Icon(Icons.calendar_today,
                            color: Colors.deepPurple),
                        title: const Text('Age'),
                        subtitle: Text(userAge), // Display age from Firestore
                      ),
                      ListTile(
                        leading:
                            const Icon(Icons.male, color: Colors.deepPurple),
                        title: const Text('Gender'),
                        subtitle:
                            Text(userGender), // Display gender from Firestore
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Fitness Charts Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Fitness Progress',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const Divider(),
                      SizedBox(
                        height: 200,
                        child: LineChart(
                          LineChartData(
                            gridData: const FlGridData(show: false),
                            titlesData: const FlTitlesData(show: true),
                            borderData: FlBorderData(show: true),
                            lineBarsData: [
                              LineChartBarData(
                                spots: [
                                  const FlSpot(0, 3),
                                  const FlSpot(1, 4),
                                  const FlSpot(2, 6),
                                  const FlSpot(3, 8),
                                  const FlSpot(4, 10),
                                ],
                                isCurved: true,
                                color: Colors.deepPurple,
                                barWidth: 4,
                                isStrokeCapRound: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'This chart represents your weekly fitness progress.',
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Edit Profile Button
              ElevatedButton(
                onPressed: () {
                  // Add functionality to edit profile
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                child: const Text(
                  'Edit Profile',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
