import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habit_tracker_app/App_Modules/Home_Screen/Habit_Title.dart';

class TodaySection extends StatelessWidget {
  final DateTime selectedDate;
  const TodaySection({super.key, required this.selectedDate});

  String get dayKey =>
      "${selectedDate.year.toString().padLeft(4, '0')}-"
      "${selectedDate.month.toString().padLeft(2, '0')}-"
      "${selectedDate.day.toString().padLeft(2, '0')}";

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(child: Text("User not logged in"));
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('habits')
          .where('userId', isEqualTo: user.uid)
          .where('isActive', isEqualTo: true)
          .orderBy('createdAt')
          .snapshots(),
      builder: (context, habitSnapshot) {
        if (habitSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!habitSnapshot.hasData ||
            habitSnapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text(
              "No habits added yet",
              style: TextStyle(color: Colors.grey),
            ),
          );
        }

        final habits = habitSnapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.only(top: 12),
          itemCount: habits.length,
          itemBuilder: (context, index) {
            final habit = habits[index];
            final habitId = habit.id;
            final habitData = habit.data();

            return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('habits_log')
                  .where('habitId', isEqualTo: habitId)
                  .where('date', isEqualTo: dayKey)
                  .snapshots(),
              builder: (context, logSnapshot) {
                int progress = 0;

                if (logSnapshot.hasData &&
                    logSnapshot.data!.docs.isNotEmpty) {
                  progress =
                      logSnapshot.data!.docs.first.data()['progress'] ?? 0;
                }

                return HabitTile(
                  habitId: habitId,
                  title: habitData['title'],
                  icon: habitData['icon'],
                  goal: habitData['goal'],
                  unit: habitData['unit'],
                  progress: progress,
                  dateKey: dayKey,
                );
              },
            );
          },
        );
      },
    );
  }
}

class _HabitTile extends StatelessWidget {
  final String habitId;
  final String title;
  final String icon;
  final int goal;
  final int progress;
  final String unit;
  final String dateKey;

  const _HabitTile({
    required this.habitId,
    required this.title,
    required this.icon,
    required this.goal,
    required this.progress,
    required this.unit,
    required this.dateKey,
  });

  Future<void> _increment() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final logQuery = await FirebaseFirestore.instance
        .collection('habits_log')
        .where('habitId', isEqualTo: habitId)
        .where('date', isEqualTo: dateKey)
        .get();

    if (logQuery.docs.isEmpty) {
      await FirebaseFirestore.instance.collection('habits_log').add({
        "habitId": habitId,
        "userId": user.uid,
        "date": dateKey,
        "progress": 1,
        "completed": false,
      });
    } else {
      final doc = logQuery.docs.first;
      final current = doc['progress'];

      await doc.reference.update({
        "progress": current + 1,
        "completed": current + 1 >= goal,
      });
    }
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

          GestureDetector(
            onTap: _increment,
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