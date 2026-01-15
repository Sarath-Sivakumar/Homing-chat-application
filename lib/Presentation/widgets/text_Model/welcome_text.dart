import 'package:flutter/material.dart';
import 'package:homing/Data/repositories/userRepository.dart';

class WelcomeMessage extends StatefulWidget {
  const WelcomeMessage({Key? key}) : super(key: key);

  @override
  _WelcomeMessageState createState() => _WelcomeMessageState();
}

class _WelcomeMessageState extends State<WelcomeMessage> {
  late Future<String?> _userNameFuture;

  @override
  void initState() {
    super.initState();
    _userNameFuture = getname();
  }

  Future<String?> getname() async {
    UserRepository userRepository = UserRepository();
    String? userName = await userRepository.getUserData('firstName');
    return userName;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: FutureBuilder<String?>(
        future: _userNameFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Text(
              'Welcome back, ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w300,
                letterSpacing: -0.40,
              ),
            );
          } else if (snapshot.hasError) {
            return Text(
              'Error: ${snapshot.error}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w300,
                letterSpacing: -0.40,
              ),
            );
          } else {
            final userName = snapshot.data;
            return Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'Welcome back, ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w300,
                      letterSpacing: -0.40,
                    ),
                  ),
                  TextSpan(
                    text: userName ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.10,
                    ),
                  )
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
