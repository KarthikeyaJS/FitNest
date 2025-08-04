import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:workout/firebase_options.dart';
import 'package:workout/pages/home_page.dart';
import 'package:workout/pages/login_page.dart';
import 'package:workout/pages/welcome_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeView(),
    );
  }
}
