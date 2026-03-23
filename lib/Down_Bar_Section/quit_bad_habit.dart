import 'package:flutter/material.dart';
import 'package:habit_tracker_app/Down_Bar_Section/create_Custom_habit.dart';


import 'popular_habit_card.dart';

class QuitBadHabit extends StatelessWidget {
  final String habitType;
  const QuitBadHabit({super.key, required this.habitType});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          const Text(
            "QUIT BAD HABIT",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),

          const SizedBox(height: 12),

          /// CREATE CUSTOM HABIT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F7FB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Text(
                  "Create Custom Habit",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CreateCustomHabitPage(
                          habitType: habitType,
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// POPULAR HABITS
          const Text(
            "POPULAR HABITS",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              PopularHabitCard(title: "Junk Food", emoji: "🍔", unit: "times"),
              PopularHabitCard(title: "Sleep Late", emoji: "🌙", unit: "times"),
              PopularHabitCard(title: "Smoking", emoji: "🚬", unit: "times"),
              PopularHabitCard(title: "Alcohol", emoji: "🍺", unit: "times"),
              PopularHabitCard(title: "Social Media", emoji: "📱", unit: "min"),
            ],
          ),
        ],
      ),
    );
  }
}
