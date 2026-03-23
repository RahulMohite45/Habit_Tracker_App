import 'package:flutter/material.dart';
import 'package:habit_tracker_app/Down_Bar_Section/Clipper_part_sheet.dart';
import 'package:habit_tracker_app/Down_Bar_Section/create_Custom_habit.dart';
import 'popular_habit_card.dart';


class NewGoodHabit extends StatelessWidget {
  final String habitType;
  const NewGoodHabit({super.key, required this.habitType});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.35,
      child: ClipPath(
        clipper: WaveTopClipper(),// 👈 MAGIC HERE
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔘 CENTER DOT
                Center(
                  child: Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE0E0E0),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

                const Text(
                  "NEW GOOD HABIT",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),

                const SizedBox(height: 12),

                /// CREATE CUSTOM HABIT
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 16),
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
                       Navigator.of(context, rootNavigator: true).pop();
                       Future.delayed(const Duration(milliseconds: 200), () {
                       Navigator.of(context, rootNavigator: true).push(
                       MaterialPageRoute(
                       builder: (_) => CreateCustomHabitPage(
                       habitType: habitType,
                       ),
                      ),
                    );
                   });
                  },
                ),
               ],
              ),
             ),

                const SizedBox(height: 20),

                const Text(
                  "POPULAR HABITS",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),

                const SizedBox(height: 12),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: const [
                    PopularHabitCard(title: "Walk", emoji: "🚶", unit: "steps",),
                    PopularHabitCard(title: "Drink Water", emoji: "💧", unit: "ml"),
                    PopularHabitCard(title: "Read Books", emoji: "📖", unit: "min"),
                    PopularHabitCard(title: "Meditate", emoji: "🧘", unit: "min"),
                    PopularHabitCard(title: "Journal", emoji: "📔", unit: "times"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
