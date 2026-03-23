import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:habit_tracker_app/App_Modules/Home_Screen/time_line_view.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = useState(0); // Today | Clubs
    final selectedDate = useState(DateTime.now()); // Calendar date
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔝 TOP ICON BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _iconBox(CupertinoIcons.calendar),
                  _iconBox(CupertinoIcons.bell),
                ],
              ),

              const SizedBox(height: 20),

              /// 👋 USER GREETING
              StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                stream: FirebaseFirestore.instance
                    .collection('ProfileUserData')
                    .doc(user!.uid)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const SizedBox();
                  final data = snapshot.data!.data();
                  final name = data?['name'] ?? '';

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hi 👋",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Let's make habits together!",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 24),

              /// 🔘 TODAY | CLUBS SWITCH
              Container(
                height: 44,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDEEF2),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Stack(
                  children: [
                    AnimatedAlign(
                      duration: const Duration(milliseconds: 300),
                      alignment: selectedIndex.value == 0
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: Container(
                        width:
                            (MediaQuery.of(context).size.width - 48) / 2,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3F51F3),
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        _tabLabel("Today", 0, selectedIndex),
                        _tabLabel("Clubs", 1, selectedIndex),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              /// 📅 STATIC CALENDAR
              TimeLineView(
                selectedDate: selectedDate.value,
                onselectedDateChanged: (date) {
                  selectedDate.value = date;
                },
              ),

              const SizedBox(height: 12),

              /// ⬇️ TAB CONTENT
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: selectedIndex.value == 0
                      ? TodaySection(selectedDate: selectedDate.value)
                      : const ClubsSection(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔘 TAB LABEL
  Widget _tabLabel(
      String text, int index, ValueNotifier<int> selectedIndex) {
    final isSelected = selectedIndex.value == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => selectedIndex.value = index,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  /// 🔲 ICON BOX
  Widget _iconBox(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Icon(icon, size: 22),
    );
  }
}

/// 🟦 TODAY CONTENT
class TodaySection extends StatelessWidget {
  final DateTime selectedDate;

  const TodaySection({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Habits for ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// 🟩 CLUBS CONTENT
class ClubsSection extends StatelessWidget {
  const ClubsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Clubs content here",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}