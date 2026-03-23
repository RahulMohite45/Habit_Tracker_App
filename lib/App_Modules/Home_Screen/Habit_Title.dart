import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HabitTile extends StatelessWidget {
  final String habitId;
  final String title;
  final String icon;
  final int goal;
  final int progress;
  final String unit;
  final String dateKey;

  const HabitTile({
    super.key,
    required this.habitId,
    required this.title,
    required this.icon,
    required this.goal,
    required this.progress,
    required this.unit,
    required this.dateKey,
  });

  Future<void> _incrementProgress() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final ref = FirebaseFirestore.instance
        .collection('habits_log')
        .doc("$habitId-$dateKey");

    await ref.set({
      "userId": user.uid,
      "habitId": habitId,
      "date": dateKey,
      "progress": progress + 1,
      "completed": (progress + 1) >= goal,
      "updatedAt": FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Widget build(BuildContext context) {
    final percent = (progress / goal).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          /// ICON + PROGRESS
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 42,
                height: 42,
                child: CircularProgressIndicator(
                  value: percent,
                  strokeWidth: 3,
                  backgroundColor: Colors.grey.shade200,
                ),
              ),
              Text(icon, style: const TextStyle(fontSize: 18)),
            ],
          ),

          const SizedBox(width: 12),

          /// TITLE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  "$progress / $goal $unit",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          /// + BUTTON
          GestureDetector(
            onTap: _incrementProgress,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}
