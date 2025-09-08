import 'package:shared_preferences/shared_preferences.dart';

// Service class to handle authentication token storage and retrieval
// Uses SharedPreferences to persist data locally on the device
class AuthStore {
  // Key used to store the JWT token in SharedPreferences
  static const String _key = "jwt_token";

  // Save authentication token to local storage
  // This method stores the token so the user stays logged in
  Future<void> saveToken(String token) async {
    try {
      // Get SharedPreferences instance
      final prefs = await SharedPreferences.getInstance();
      // Store the token with the specified key
      await prefs.setString(_key, token);
    } catch (e) {
      // Handle any errors that might occur during storage
      print("Error saving token: $e");
    }
  }

  // Retrieve authentication token from local storage
  // Returns the stored token or null if no token exists
  Future<String?> getToken() async {
    try {
      // Get SharedPreferences instance
      final prefs = await SharedPreferences.getInstance();
      // Retrieve the token using the specified key
      return prefs.getString(_key);
    } catch (e) {
      // Handle any errors that might occur during retrieval
      print("Error getting token: $e");
      return null;
    }
  }

  // Clear authentication token from local storage
  // This method is called when user logs out
  Future<void> clearToken() async {
    try {
      // Get SharedPreferences instance
      final prefs = await SharedPreferences.getInstance();
      // Remove the token using the specified key
      await prefs.remove(_key);
    } catch (e) {
      // Handle any errors that might occur during removal
      print("Error clearing token: $e");
    }
  }

  // Check if user is currently logged in
  // Returns true if a token exists and is not empty
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
