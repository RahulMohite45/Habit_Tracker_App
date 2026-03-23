import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IntroPage3 extends StatelessWidget {
  const IntroPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF3139ff),
      child: SafeArea(
        child: Stack(
          children: [

            // -------------------------
            // MAIN CONTENT (your column)
            // -------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),

                  Image.asset(
                    'assets/page3.png',
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 80),

                  const Text(
                    'Stay Together\nand Strong',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 46,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Find friends to discuss common topics.\nComplete challenges together',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            // -------------------------
            // FLOATING DOTS (Your SVG)
            // -------------------------
            Positioned(
              top: 15,   // ← correct position to make it visible!
              left: 25,  // ← visible in your layout
              child: SvgPicture.asset(
                'assets/Dots (1).svg',
                height: 110,      // adjust size
                width: 110,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


