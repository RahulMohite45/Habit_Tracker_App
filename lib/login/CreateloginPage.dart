import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Createloginpage extends StatefulWidget {
  const Createloginpage({super.key});

  @override
  State<Createloginpage> createState() => _CreateloginpageState();
}

class _CreateloginpageState extends State<Createloginpage> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();

  bool isLoading = false;
  bool obscurePass = true;
  bool obscureConfirm = true;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    confirmCtrl.dispose();
    super.dispose();
  }




  void showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  Future<void> createAccount() async {
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text.trim();
    final confirm = confirmCtrl.text.trim();

    if (email.isEmpty || pass.isEmpty || confirm.isEmpty) {
      showSnack("Please fill all fields", isError: true);
      return;
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      showSnack("Enter a valid email", isError: true);
      return;
    }

    if (pass.length < 6) {
      showSnack("Password must be at least 6 characters", isError: true);
      return;
    }

    if (pass != confirm) {
      showSnack("Passwords do not match", isError: true);
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: pass);

      showSnack("Account created successfully!");

      if (!mounted) return;
      Navigator.pop(context); // Go back to login page
    } on FirebaseAuthException catch (e) {
      showSnack(e.message ?? "Signup failed", isError: true);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create account"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(
                labelText: "E-mail",
                hintText: "Enter your e-mail",
              ),
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 16),

            TextField(
              controller: passCtrl,
              obscureText: obscurePass,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter password",
                suffixIcon: IconButton(
                  icon: Icon(
                      obscurePass ? Icons.visibility_off : Icons.visibility),
                  onPressed: () {
                    setState(() => obscurePass = !obscurePass);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: confirmCtrl,
              obscureText: obscureConfirm,
              decoration: InputDecoration(
                labelText: "Confirm Password",
                hintText: "Re-enter password",
                suffixIcon: IconButton(
                  icon: Icon(
                      obscureConfirm ? Icons.visibility_off : Icons.visibility),
                  onPressed: () {
                    setState(() => obscureConfirm = !obscureConfirm);
                  },
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoading ? null : createAccount,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F51F3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2)
                    : const Text(
                        "Create account",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
              ),
            ),

            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }
}
