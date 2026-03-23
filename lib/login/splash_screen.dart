import 'package:flutter/material.dart';
import 'package:habit_tracker_app/login/emaillogin.dart';
import 'package:habit_tracker_app/login/intro_page1.dart';
import 'package:habit_tracker_app/login/intro_page2.dart';
import 'package:habit_tracker_app/login/intro_page3.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  //Controler
  final PageController _controller = PageController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children:[ 
          //page View
        PageView(
          controller: _controller,
        children: [
         IntroPage1(),
         IntroPage2(),
         IntroPage3(),
        ],
       ),
       //Dot Indicater
       Positioned(
        left:0,
        right: 0,
        bottom:240,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsetsGeometry.only(left:30),
          child: SmoothPageIndicator(
            controller: _controller, count: 3,
            effect: WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.white,
              dotColor: Colors.white.withOpacity(0.5)
            ),
          ),
        ),
       ),
      ),

       //fixed Buttons for Bottom
       Positioned(
        left:0,
        right: 0,
        bottom: 0,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //Continue with Email Button
              ElevatedButton(
                onPressed: (){
                   // Navigate to email signup
                   Navigator.push(context, MaterialPageRoute(builder: (context) => Email()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor : Colors.white,
                foregroundColor: Colors.black,
                minimumSize: Size(double.infinity, 56),
                shape:RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28)
                ),
                elevation: 1,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_forward,size:20),
                  SizedBox(width: 8,),
                  Text(
                    'Continue with E-mail',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
              ),
              
              SizedBox(height: 12,),

              //Social login Buttons row
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        //Handle Apple Login
                    },
                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      minimumSize: Size(0,56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      elevation: 1,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.apple, size:20),
                        SizedBox(width: 6,),
                        Text(
                          'Apple',
                          style: TextStyle(fontSize: 14),
                        )
                      ],
                     )
                    ),
                  ),
                  SizedBox(width: 8),

                  //FaceBook Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        //FaceBook login page
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        minimumSize: Size(0,56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 1,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.facebook,size: 20,color: Colors.lightBlue,),
                          SizedBox(width: 6,),
                          Text(
                            'FaceBook',
                            style:TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  )
                ],
              ),
              SizedBox(height: 12,),

              //Text down 
              Text(
                'By continuing you agree Terms of Services & Privacy Policy',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 20,),
            ],
          ),
        ),
       )
     ],
    )
  );
 }
} 
