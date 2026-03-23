import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:habit_tracker_app/App_Modules/Home_Screen/Home_screen.dart';
import 'package:habit_tracker_app/App_Modules/Profile_screen.dart';
import 'package:habit_tracker_app/App_Modules/Rewards_screen.dart';
import 'package:habit_tracker_app/App_Modules/Search_screen.dart';
import 'package:habit_tracker_app/Down_Bar_Section/Add_Habit_Bottom.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    SearchScreen(),
    SizedBox(), // ➕ placeholder
    RewardsScreen(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: Colors.white.withOpacity(0.25)),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  child: GNav(
                    selectedIndex: _selectedIndex,
                    onTabChange: (index) {
                      if (index == 2) {
                        _openAddHabitBottomSheet(context);
                        return;
                      }

                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    gap: 8,
                    iconSize: 24,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 12),
                    duration: const Duration(milliseconds: 400),
                    color: Colors.grey.shade700,
                    activeColor: Colors.white,
                    tabBackgroundColor:
                        Colors.deepPurple.withOpacity(0.9),
                    tabs: const [
                      GButton(icon: Icons.home, text: 'Home'),
                      GButton(icon: Icons.explore, text: 'Explore'),
                      GButton(icon: Icons.add_circle, text: 'Add'),
                      GButton(icon: Icons.card_giftcard, text: 'Rewards'),
                      GButton(icon: Icons.person, text: 'Profile'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

   void _openAddHabitBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (_) => const AddHabitBottomSheet(),
    );
  }
}


