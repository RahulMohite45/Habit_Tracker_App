import 'package:flutter/material.dart';
import 'package:habit_tracker_app/Down_Bar_Section/good_habit_bottom.dart';
import 'package:habit_tracker_app/Down_Bar_Section/quit_bad_habit.dart';


class AddHabitBottomSheet extends StatelessWidget {
  const AddHabitBottomSheet({super.key});

  /// OPEN GOOD HABIT PAGE
  void _openGoodHabit(BuildContext context) {
    Navigator.pop(context); // close bottom sheet first

    Future.delayed(const Duration(milliseconds: 200), () {
      showModalBottomSheet(
       context: context,
       isScrollControlled: true,
       backgroundColor: Colors.transparent,
       builder: (_) => const NewGoodHabit(habitType: "good"),
     );
    });
  }

  /// OPEN BAD HABIT PAGE
  void _openBadHabit(BuildContext context) {
    Navigator.pop(context); // close bottom sheet first

    Future.delayed(const Duration(milliseconds: 200), () {
      showModalBottomSheet(
       context: context,
       isScrollControlled: true,
       backgroundColor: Colors.transparent,
       builder: (_) => const QuitBadHabit(habitType: "bad"),
     );

    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        /// MAIN SHEET
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// DRAG HANDLE
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              /// GOOD / BAD HABIT
              Row(
                children: [
                  _habitCard(
                    title: "Quit Bad Habit",
                    subtitle: "Never too late…",
                    icon: Icons.close,
                    iconBg: Colors.red.shade100,
                    iconColor: Colors.red,
                    onTap: () => _openBadHabit(context),
                  ),
                  const SizedBox(width: 12),
                  _habitCard(
                    title: "New Good Habit",
                    subtitle: "For a better life",
                    icon: Icons.check,
                    iconBg: Colors.green.shade100,
                    iconColor: Colors.green,
                    onTap: () => _openGoodHabit(context),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// ADD MOOD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7FB),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Add Mood",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "How’re you feeling?",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _MoodEmoji("😡"),
                        _MoodEmoji("😕"),
                        _MoodEmoji("🙂"),
                        _MoodEmoji("😊"),
                        _MoodEmoji("😍"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        /// CLOSE BUTTON
        Positioned(
          bottom: 20,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: Color(0xFF3F51F3),
                shape: BoxShape.circle,
              ),
              child:
                  const Icon(Icons.close, color: Colors.white, size: 26),
            ),
          ),
        ),
      ],
    );
  }

  /// HABIT CARD
  static Widget _habitCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 14,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// MOOD EMOJI
class _MoodEmoji extends StatelessWidget {
  final String emoji;
  const _MoodEmoji(this.emoji);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Center(
        child: Text(emoji, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}


