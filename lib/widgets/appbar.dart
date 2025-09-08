import 'package:flutter/material.dart';
import 'package:todoapp/services/auth_store.dart';
import 'package:todoapp/screens/Signinpage.dart';

// Custom app bar widget with logout functionality
class customAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showLogout; // Whether to show logout button

  const customAppbar({
    super.key,
    required this.title,
    this.showLogout = true, // Default to showing logout button
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // App bar title
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true, // Center the title
      backgroundColor: Colors.purpleAccent,

      // Leading widget (left side) - Logout button
      leading: showLogout
          ? Padding(
              padding: const EdgeInsets.only(left: 10),
              child: IconButton(
                icon: const Icon(Icons.logout, color: Colors.black, size: 28),
                onPressed: () => _showLogoutDialog(context),
              ),
            )
          : null,

      // Actions (right side) - Settings button
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: IconButton(
            icon: const Icon(Icons.settings, color: Colors.black, size: 28),
            onPressed: () {
              // TODO: Add settings functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Settings coming soon!"),
                  backgroundColor: Colors.purpleAccent,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Show confirmation dialog before logging out
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            // Cancel button
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
            // Logout button
            TextButton(
              onPressed: () async {
                // Clear stored authentication token
                final authStore = AuthStore();
                await authStore.clearToken();

                // Close dialog
                Navigator.of(context).pop();

                // Navigate to login screen
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const SigninPage()),
                  (route) => false, // Remove all previous routes
                );

                // Show logout message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("✅ Logged out successfully"),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
