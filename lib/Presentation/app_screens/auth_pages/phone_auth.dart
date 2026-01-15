  import 'dart:developer';

  import 'package:firebase_auth/firebase_auth.dart';
  import 'package:flutter/material.dart';
  import 'package:shared_preferences/shared_preferences.dart';
  import 'package:homing/Presentation/app_screens/fragment_pages/home_page.dart';
  import 'package:homing/Presentation/app_screens/auth_pages/profile_builder.dart';
  import 'package:homing/config/utils/navigation_utils.dart';

  import '../../widgets/button_Model/basic_button.dart';
  import '../../widgets/textfield_Model/basic_textfield.dart';

  class AuthPage extends StatefulWidget {
    const AuthPage({Key? key}) : super(key: key);

    @override
    State<AuthPage> createState() => _AuthPageState();
  }

  class _AuthPageState extends State<AuthPage> {
    final TextEditingController _phoneNumber = TextEditingController();
    final TextEditingController _otpController = TextEditingController();

    final FirebaseAuth _auth = FirebaseAuth.instance;
    String _verificationId = "";
    bool _otpVisibility = false;

    Future<void> navigateToHomePage() async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('phoneNumber', _phoneNumber.text.trim());
      nextScreenReplace(context, const Homepage());
    }

    Future<void> navigateToProfileBuilder() async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('phoneNumber', _phoneNumber.text.trim());
      nextScreenReplace(context, const ProfileBuilder());
    }

    Future<void> signInWithPhoneNumber() async {
      try {
        final PhoneVerificationCompleted verified =
            (PhoneAuthCredential authResult) {
          // Handle automatic verification if applicable.
        };

        final PhoneVerificationFailed verificationFailed =
            (FirebaseAuthException authException) {
          print('Phone verification failed: ${authException.message}');
        };

        final PhoneCodeSent smsSent = (String verId, [int? forceResend]) {
          // Handle the SMS verification code sent to the user
          _verificationId = verId;
          ///message sent
          log('message sent');
          setState(() {
            _otpVisibility = true;
          });
        };

        final PhoneCodeAutoRetrievalTimeout autoTimeout = (String verId) {
          // Called when the auto-sms-code retrieval has timed out.
          _verificationId = verId;
        };

        await _auth.verifyPhoneNumber(
          phoneNumber: _phoneNumber.text,
          verificationCompleted: verified,
          verificationFailed: verificationFailed,
          codeSent: smsSent,
          codeAutoRetrievalTimeout: autoTimeout,
        );
      } catch (e) {
        print('Error during phone number verification: $e');
      }
    }

    Future<void> signInWithOTP() async {
      try {
        AuthCredential credential = PhoneAuthProvider.credential(
          verificationId: _verificationId,
          smsCode: _otpController.text,
        );

        final UserCredential authResult =
        await _auth.signInWithCredential(credential);

        final User? user = authResult.user;

        if (user != null) {
          // User signed in successfully
          navigateToHomePage(); // Replace with your navigation logic
        } else {
          // Handle sign-in failure
          print('Phone authentication failed.');
        }
      } catch (e) {
        print('Error during OTP verification: $e');
      }
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.black54,
        body: Stack(
          children: [
            Container(
              color: Colors.black,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/homing.png', scale: 4.0),
                const SizedBox(height: 50),
                const Text(
                  'Get started!',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 36,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Continue with Phone number',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w300,
                    fontFamily: 'Inter',
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                !_otpVisibility
                    ? BasicTextField(
                  controller: _phoneNumber,
                  hinttext: 'Phone number',
                  hiddentext: false,
                  suffix: const Icon(Icons.phone, color: Colors.white),
                  suffixontap: () {},
                )
                    : BasicTextField(
                  controller: _otpController,
                  hinttext: 'OTP',
                  hiddentext: false,
                  suffix: const Icon(Icons.lock, color: Colors.white),
                  suffixontap: () {},
                ),
                const SizedBox(height: 30),
                Basic_Button(
                  Action_name: _otpVisibility ? 'Verify OTP' : 'Get OTP',
                  ontap: authUser,
                ),
              ],
            ),
          ],
        ),
      );
    }
    void authUser() {
      if (_otpVisibility) {
        signInWithOTP();
      } else {
        signInWithPhoneNumber();
      }
    }

  }
