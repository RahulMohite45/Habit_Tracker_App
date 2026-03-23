import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:habit_tracker_app/login/splash_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FrontScreen extends StatelessWidget {
 
  
  const FrontScreen({
    super.key,
   
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash : Center(
        child: SvgPicture.asset(
          'assets/Headline 1.svg',
          width:300,
          height: 300,
      ),
      ),
      nextScreen: SplashScreen(),
      backgroundColor: Color(0xFF3139ff),
    );
  }
}