import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:todoapp/screens/homepage.dart';
import 'package:todoapp/screens/signupscreen.dart';
import 'package:todoapp/services/auth_store.dart';
import 'package:todoapp/services/api_config.dart';
import 'package:todoapp/widgets/appbar.dart';

// Sign in page for existing users to log in
class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  // Controllers to manage text input fields
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Loading state for the login button
  bool _isLoading = false;

  // Instance of AuthStore to save authentication token
  final AuthStore _authStore = AuthStore();

  // Function to handle user login
  Future<void> _loginUser() async {
    // Remove extra spaces from input
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Validate that both fields are filled
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("⚠️ Email & Password required"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Show loading state
    setState(() => _isLoading = true);

    try {
      // Send POST request to login API
      final response = await http.post(
        Uri.parse(ApiConfig.loginEndpoint),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      // Parse the response
      final data = jsonDecode(response.body);

      // Check if login was successful
      if (response.statusCode == 200 && data["status"] == true) {
        // Save the authentication token
        if (data["token"] != null) {
          await _authStore.saveToken(data["token"]);
        }

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("✅ Login Successful"),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to todo screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TodoScreen()),
        );
      } else {
        // Show error message from server
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("❌ ${data["message"] ?? "Login Failed"}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Show network error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("⚠️ Network Error: $e"),
          backgroundColor: Colors.orange,
        ),
      );
    } finally {
      // Hide loading state
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "L O G I N"),
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Welcome text
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // Email input field
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),

              // Password input field
              TextField(
                controller: _passwordController,
                obscureText: true, // Hide password text
                decoration: InputDecoration(
                  hintText: "Password",
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 24),

              // Login button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _loginUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Login", style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),

              // Link to sign up page
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Colors.purpleAccent,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
