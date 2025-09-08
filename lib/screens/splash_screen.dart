import 'package:flutter/material.dart';
import 'package:todoapp/screens/homepage.dart';
import 'package:todoapp/screens/Signinpage.dart';
import 'package:todoapp/services/auth_store.dart';

// Splash screen that shows while checking user authentication status
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Instance of AuthStore to handle token operations
  final AuthStore _authStore = AuthStore();

  @override
  void initState() {
    super.initState();
    // Check login status when screen loads
    _checkLogin();
  }

  // Check if user is already logged in by looking for stored token
  Future<void> _checkLogin() async {
    // Get stored authentication token
    final token = await _authStore.getToken();

    // Add a 2-second delay to show splash screen
    await Future.delayed(const Duration(seconds: 2));

    // Check if widget is still mounted (user hasn't navigated away)
    if (!mounted) return;

    // If token exists and is not empty, user is logged in
    if (token != null && token.isNotEmpty) {
      // Navigate to todo screen (home page)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TodoScreen()),
      );
    } else {
      // No token found, navigate to login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SigninPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo or icon
            Icon(
              Icons.check_circle_outline,
              size: 80,
              color: Colors.purpleAccent,
            ),
            const SizedBox(height: 20),
            // App title
            const Text(
              "Todo App",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 30),
            // Loading indicator
            const CircularProgressIndicator(color: Colors.purpleAccent),
          ],
        ),
      ),
    );
  }
}
