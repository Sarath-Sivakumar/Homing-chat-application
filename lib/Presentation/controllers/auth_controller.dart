import 'package:flutter/material.dart';
import 'package:homing/Domain/services/pushNotification.dart';
import '../../Data/repositories/authRepository.dart';
import '../../config/utils/navigation_utils.dart';
import '../../config/utils/ui_utils.dart';
import '../app_screens/auth_pages/phone_auth.dart';
import '../app_screens/fragment_pages/home_page.dart';

class AuthChecker extends StatefulWidget {
  const AuthChecker({Key? key}) : super(key: key);

  @override
  State<AuthChecker> createState() => _AuthCheckerState();
}

class _AuthCheckerState extends State<AuthChecker> {
  final AuthRepository _authRepository = AuthRepository();

  @override
  void initState() {
    super.initState();
    _checkUserAuthentication();
  }

  Future<void> _checkUserAuthentication() async {
    final user = await _authRepository.checkUserSignIn();
    final userId = await getPhoneNumber();
    if (user) {
      PushMessagingService().updateToken(userId);
      nextScreenReplace(context, const Homepage());
    } else {
      nextScreenReplace(context, const AuthPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
