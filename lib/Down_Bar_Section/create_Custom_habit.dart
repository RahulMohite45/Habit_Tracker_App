import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habit_tracker_app/App_Modules/Home_Screen/Home_screen.dart';

class CreateCustomHabitPage extends StatefulWidget {
  final String habitType; // "good" or "bad"

  const CreateCustomHabitPage({
    super.key,
    required this.habitType,
  });

  @override
  State<CreateCustomHabitPage> createState() => _CreateCustomHabitPageState();
}

class _CreateCustomHabitPageState extends State<CreateCustomHabitPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _goalController = TextEditingController();

  String selectedIcon = "⭐";
  String selectedUnit = "times";

  bool reminderEnabled = false;
  bool repeatEveryDay = true;

  bool isSaving = false;
  bool isSaved = false;

  TimeOfDay reminderTime = const TimeOfDay(hour: 9, minute: 30);

  /// ICON → UNIT MAP
  void _updateUnitByIcon(String icon) {
    switch (icon) {
      case "🚶":
        selectedUnit = "km";
        break;
      case "💧":
        selectedUnit = "liters";
        break;
      case "📖":
        selectedUnit = "minutes";
        break;
      case "🧘":
        selectedUnit = "minutes";
        break;
      case "📔":
        selectedUnit = "times";
        break;
      default:
        selectedUnit = "times";
    }
  }

  /// 🔥 SAVE HABIT TO FIRESTORE
  Future<void> _saveHabit() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (_titleController.text.trim().isEmpty ||
        _goalController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }
    // validate numeric goal
    final goalText = _goalController.text.trim();
    final goalValue = int.tryParse(goalText);
    if (goalValue == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid number for goal")),
      );
      return;
    }

    setState(() => isSaving = true);

    try {
      await FirebaseFirestore.instance.collection('habits').add({
        "userId": user.uid,
        "habitType": widget.habitType,
        "title": _titleController.text.trim(),
        "icon": selectedIcon,
        "goal": goalValue,
        "unit": selectedUnit,
        "isActive": true,
        "repeat": repeatEveryDay ? "everyday" : "daily",
        "reminderEnabled": reminderEnabled,
        "reminderTime": reminderEnabled
            ? "${reminderTime.hour}:${reminderTime.minute}"
            : null,
        "createdAt": FieldValue.serverTimestamp(),
      });

      setState(() {
        isSaving = false;
        isSaved = true;
      });

      await Future.delayed(const Duration(milliseconds: 700));
      if (mounted) {
        // Navigate to HomeScreen and remove previous routes so user lands on home
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      setState(() => isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving habit: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create Custom Habit",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// NAME
            const Text("NAME", style: _labelStyle),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: "Enter habit name",
              ),
            ),

            const SizedBox(height: 20),

            /// ICON PICKER
            const Text("ICON", style: _labelStyle),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                final icon = await showModalBottomSheet<String>(
                  context: context,
                  builder: (_) => const _IconPickerSheet(),
                );
                if (icon != null) {
                  setState(() {
                    selectedIcon = icon;
                    _updateUnitByIcon(icon);
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Text(selectedIcon,
                        style: const TextStyle(fontSize: 26)),
                    const SizedBox(width: 12),
                    const Text(
                      "Choose Icon",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// GOAL
            const Text("GOAL", style: _labelStyle),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _goalController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Enter goal",
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  selectedUnit,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// REPEAT
            const Text("REPEAT", style: _labelStyle),
            Row(
              children: [
                Radio<bool>(
                  value: false,
                  groupValue: repeatEveryDay,
                  onChanged: (_) =>
                      setState(() => repeatEveryDay = false),
                ),
                const Text("Daily"),
                const SizedBox(width: 20),
                Radio<bool>(
                  value: true,
                  groupValue: repeatEveryDay,
                  onChanged: (_) =>
                      setState(() => repeatEveryDay = true),
                ),
                const Text("Every day"),
              ],
            ),

            const SizedBox(height: 24),

            /// REMINDER
            const Text("REMINDER", style: _labelStyle),
            SwitchListTile(
              value: reminderEnabled,
              onChanged: (v) => setState(() => reminderEnabled = v),
              title: const Text("Enable Reminder"),
            ),

            if (reminderEnabled)
              ListTile(
                title: Text("Time: ${reminderTime.format(context)}"),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: reminderTime,
                  );
                  if (picked != null) {
                    setState(() => reminderTime = picked);
                  }
                },
              ),

            const SizedBox(height: 30),

            /// ADD HABIT BUTTON (ANIMATED)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isSaving || isSaved ? null : _saveHabit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F51F3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: isSaved
                      ? Row(
                          key: const ValueKey("saved"),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.check_circle, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              "Saved",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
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
                              key: ValueKey("add"),
                              "Add Habit",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ICON PICKER
class _IconPickerSheet extends StatelessWidget {
  const _IconPickerSheet();

  @override
  Widget build(BuildContext context) {
    final icons = ["💧", "🚶", "📖", "🧘", "📔", "🔥", "🏃", "🍎"];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: icons.map((e) {
          return GestureDetector(
            onTap: () => Navigator.pop(context, e),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Center(
                child: Text(e,
                    style: const TextStyle(fontSize: 26)),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

const TextStyle _labelStyle = TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.bold,
);
