/*import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habit_tracker_app/App_Modules/Home_Screen/Home_screen.dart';
import 'package:habit_tracker_app/login/emaillogin.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        // 🔄 While Firebase checks login state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // ❌ User NOT logged in
        if (!snapshot.hasData) {
          return const Email();
        }

        // ✅ User logged in
        return const HomeScreen();
      },
    );
  }
}
*/
