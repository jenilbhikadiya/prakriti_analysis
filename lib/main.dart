import 'package:flutter/material.dart';
import 'package:prakriti_analysis/profile_screen.dart';
import 'package:prakriti_analysis/quiz_screen.dart';



void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prakriti Analysis',
      theme: ThemeData(
        primaryColor: Color(0xFF008080), // Example: Teal
        // ... other theme data
      ),

      // Make sure your `routes` map looks like this:
      routes: {
        '/': (context) => QuizScreen(), // Or your splash/home screen
        '/profile': (context) => ProfileScreen(), // <-- 2. ADD THIS LINE
      },

      // If you are using `initialRoute`, it might look like this:
      // initialRoute: '/',
    );
  }
}
