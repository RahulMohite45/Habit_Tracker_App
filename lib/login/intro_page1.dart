import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IntroPage1 extends StatelessWidget {
  const IntroPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF3139ff),
      child: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 20,
              left: 30,
               child:SvgPicture.asset(
                      'assets/Dots (1).svg',
                      height: 100,
                      fit: BoxFit.contain,
               ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 330,
                  child : Center(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40.0),
                      child: Image.asset(
                      'assets/Illustration.png',
                      fit: BoxFit.contain,
                     ),
                    ),
                  ),
                ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Create\nGood Habits',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height:10),
                          Text(
                            'Change your life by slowly adding new healty habits and sticking to them.',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 16,
                              height: 1.5,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 20,),
              Spacer(),
            ] 
          ),
         ],
        ),
       ),
    );
  }
}