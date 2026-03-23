import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habit_tracker_app/Down_Bar_Section/bottom_nav.dart';

class HabitSelectPage extends StatefulWidget {
  const HabitSelectPage({super.key});

  @override
  State<HabitSelectPage> createState() => _HabitSelectPageState();
}

class _HabitSelectPageState extends State<HabitSelectPage> {
  String? selectedHabit;

  bool isSaving = false;
  bool isSaved = false;

  /// 🌱 Modern habit list
  final List<Map<String, dynamic>> habits = [
    {"title": "Drink Water", "icon": Icons.water_drop_outlined},
    {"title": "Run", "icon": Icons.directions_run_rounded},
    {"title": "Read Books", "icon": Icons.menu_book_outlined},
    {"title": "Meditate", "icon": Icons.self_improvement_outlined},
    {"title": "Study", "icon": Icons.school_outlined},
    {"title": "Journal", "icon": Icons.edit_note_rounded},
    {"title": "Nature", "icon": Icons.eco_outlined},
    {"title": "Sleep", "icon": Icons.bedtime_outlined},
  ];

  /// 🔥 Save habit in SAME Firestore document
  Future<void> saveFirstHabit(String habit) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await FirebaseFirestore.instance
        .collection('ProfileUserData')
        .doc(user.uid)
        .update({
      'firstHabit': habit,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      /// 🔙 Back Button
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create Account",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            const Text(
              "Choose your first habit",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            const Text(
              "You may add more habits later",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// 🟦 HABIT GRID
            Expanded(
              child: GridView.builder(
                itemCount: habits.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  final habit = habits[index];
                  final isSelected = selectedHabit == habit["title"];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedHabit = habit["title"];
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF3F51F3)
                              : Colors.transparent,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            habit["icon"],
                            size: 42,
                            color: isSelected
                                ? const Color(0xFF3F51F3)
                                : Colors.black87,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            habit["title"],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? const Color(0xFF3F51F3)
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            /// 🔥 NEXT BUTTON WITH ANIMATION
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: selectedHabit == null || isSaving
                    ? null
                    : () async {
                        setState(() {
                          isSaving = true;
                        });

                        try {
                          await saveFirstHabit(selectedHabit!);

                          if (!mounted) return;

                          setState(() {
                            isSaved = true;
                          });

                          await Future.delayed(
                              const Duration(milliseconds: 500));

                          if (!mounted) return;

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BottomNav(),
                            ),
                          );
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text("Failed to save habit: $e"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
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
                  disabledBackgroundColor: Colors.grey.shade400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: isSaved
                      ? Row(
                          key: const ValueKey("saved"),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.check_circle,
                                color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              "Saved",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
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
                                color: Colors.white,
                              ),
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
