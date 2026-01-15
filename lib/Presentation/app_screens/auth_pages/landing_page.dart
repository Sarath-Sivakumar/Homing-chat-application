import 'package:flutter/material.dart';
import 'package:homing/Presentation/controllers/auth_controller.dart';
import 'package:homing/Presentation/widgets/button_Model/basic_button.dart';

import '../../../config/utils/navigation_utils.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({Key? key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: screenHeight * 0.5,
              // color: const Color(0xFF00D1FF),
              color: Colors.black,
              child: Image.asset(
                'assets/images/landcover.png',
                scale: 1.0,
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: screenWidth * 0.1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  Padding(
                    padding: EdgeInsets.only(right: screenWidth * 0.2),
                    child: const Text(
                      'Stay connected with your friends and family',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.72,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      Image.asset('assets/images/shield.png', scale: 2.0),
                      const SizedBox(width: 4.0),
                      const Text(
                        'Secure, private messaging',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Basic_Button(
                    Action_name: 'Get Started',
                    ontap: () {
                      nextScreen(context, const AuthChecker());
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
