import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habit_tracker_app/User_Profile/Profilepage1.dart';
import 'package:habit_tracker_app/login/CreateloginPage.dart';


class Email extends StatefulWidget {
  const Email({super.key});

  @override
  State<Email> createState() => _EmailState();
}

class _EmailState extends State<Email> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Continue with E-mail",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: false,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // EMAIL LABEL
            const Text(
              "E-MAIL",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 6),

            // EMAIL TEXT FIELD
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Enter your e-mail",
                suffixIcon: emailController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, color: Colors.grey),
                        onPressed: () {
                          emailController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.green, width: 2),
                ),
              ),
              onChanged: (value) => setState(() {}),
            ),

            const SizedBox(height: 28),

            // PASSWORD LABEL
            const Text(
              "PASSWORD",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 6),

            // PASSWORD TEXT FIELD
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: "Enter your password",
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // FORGOT PASSWORD LINK
            TextButton(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: () {},
              child: const Text(
                "I forgot my password",
                style: TextStyle(color: Colors.grey),
              ),
            ),

            const Spacer(),

            // SIGNUP TEXT
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=>const Createloginpage(),
                    ),
                  );
                },
                child: const Text(
                  "Don’t have account? Let’s create!",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // NEXT BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoading ? null : () async {
                  final email = emailController.text.trim();
                  final pass = passwordController.text.trim();

                  if (email.isEmpty || pass.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter email and password"),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  setState(() => isLoading = true);

                  try {
                    await FirebaseAuth.instance.signInWithEmailAndPassword(
                      email: email,
                      password: pass,
                    );

                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Login Successful 🎉"),
                        backgroundColor: Colors.blue,
                      ),
                    );

                    // Navigate to Create Profile Page
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CreateProfilePage()),
                    );

                  } on FirebaseAuthException catch (e) {

                    // CUSTOM FRIENDLY MESSAGES
                    String message = "Login failed";

                    if (e.code == "user-not-found") {
                      message = "No account found with this email";
                    } 
                    else if (e.code == "wrong-password") {
                      message = "Incorrect password";
                    } 
                    else if (e.code == "invalid-email") {
                      message = "Invalid email format";
                    } 
                    else if (e.code == "too-many-requests") {
                      message = "Too many attempts! Try again later.";
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(message),
                        backgroundColor: Colors.red,
                      ),
                    );

                  } finally {
                    if (mounted) setState(() => isLoading = false);
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F51F3),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),

                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2,
                      )
                    : const Text(
                        "Next",
                        style: TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold, 
                          color: Colors.white,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
