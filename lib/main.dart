import 'package:flutter/material.dart';
import 'package:todoapp/screens/splash_screen.dart';

// Main entry point of the Flutter app
void main() {
  runApp(const MainApp());
}

// Root widget of the application
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Remove debug banner
      home: SplashScreen(), // Start with splash screen to check authentication
    );
  }
}
