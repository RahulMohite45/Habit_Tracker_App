import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'gender_select_page.dart';

class CreateProfilePage extends StatefulWidget {
  const CreateProfilePage({super.key});

  @override
  State<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController surnameCtrl = TextEditingController();
  final TextEditingController birthdateCtrl = TextEditingController();

  DateTime? selectedBirthdate;

  bool isSaving = false;
  bool isSaved = false;

  @override
  void dispose() {
    nameCtrl.dispose();
    surnameCtrl.dispose();
    birthdateCtrl.dispose();
    super.dispose();
  }

  /// 🔥 Save profile to Firestore (linked with user UID)
  Future<void> saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception("User not logged in");
    }

    await FirebaseFirestore.instance
        .collection('ProfileUserData')
        .doc(user.uid)
        .set({
      'name': nameCtrl.text.trim(),
      'surname': surnameCtrl.text.trim(),
      'birthdate': Timestamp.fromDate(selectedBirthdate!),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// ❌ Clear icon inside text field
  Widget clearIcon(TextEditingController controller) {
    return controller.text.isNotEmpty
        ? IconButton(
            onPressed: () {
              controller.clear();
              setState(() {});
            },
            icon: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 14),
            ),
          )
        : const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      /// 🔙 Back button
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            /// ===== NAME =====
            const Text("NAME",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            TextField(
              controller: nameCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Enter your name",
                suffixIcon: clearIcon(nameCtrl),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.green, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// ===== SURNAME =====
            const Text("SURNAME",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            TextField(
              controller: surnameCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Enter your surname",
                suffixIcon: clearIcon(surnameCtrl),
              ),
            ),

            const SizedBox(height: 20),

            /// ===== BIRTHDATE =====
            const Text("BIRTHDATE",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            TextField(
              controller: birthdateCtrl,
              readOnly: true,
              decoration: const InputDecoration(hintText: "mm/dd/yyyy"),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime(2000),
                  firstDate: DateTime(1950),
                  lastDate: DateTime.now(),
                );

                if (date != null) {
                  selectedBirthdate = date;
                  birthdateCtrl.text =
                      "${date.month}/${date.day}/${date.year}";
                }
              },
            ),

            const Spacer(),

            /// ===== NEXT BUTTON =====
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        if (nameCtrl.text.isEmpty ||
                            surnameCtrl.text.isEmpty ||
                            selectedBirthdate == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all fields"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        setState(() => isSaving = true);

                        try {
                          await saveProfile();

                          if (!mounted) return;
                          setState(() => isSaved = true);

                          await Future.delayed(
                              const Duration(milliseconds: 700));

                          if (!mounted) return;
                          // Push GenderSelectPage and wait for the selected gender result.
                          final result = await Navigator.push<Gender?>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const GenderSelectPage(),
                            ),
                          );

                          // If user returned a gender, you can optionally save it or update state.
                          if (result != null) {
                            // Example: save gender to Firestore under the same document
                            try {
                              final user = FirebaseAuth.instance.currentUser;
                              if (user != null) {
                                await FirebaseFirestore.instance
                                    .collection('ProfileUserData')
                                    .doc(user.uid)
                                    .update({
                                  'gender': result == Gender.male ? 'male' : 'female',
                                  'updatedAt': FieldValue.serverTimestamp(),
                                });
                              }
                            } catch (e) {
                              // Non-fatal: show a message but keep the form data.
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Could not save gender: $e'),
                                  ),
                                );
                              }
                            }
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Error: $e"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } finally {
                          if (mounted) {
                            setState(() {
                              isSaving = false;
                              isSaved = false;
                            });
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F51F3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),

                /// 🔥 Button animation
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: isSaved
                      ? Row(
                          key: const ValueKey("saved"),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.check_circle, color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              "Saved",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green),
                            ),
                          ],
                        )
                      : isSaving
                          ? const SizedBox(
                              key: ValueKey("loading"),
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              key: ValueKey("next"),
                              "Next",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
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
