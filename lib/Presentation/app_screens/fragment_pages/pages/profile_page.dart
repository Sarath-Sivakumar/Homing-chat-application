import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:homing/Data/repositories/authRepository.dart';
import 'package:homing/Presentation/controllers/auth_controller.dart';
import 'package:homing/Presentation/widgets/specialwidgets/user/user_dp.dart';
import 'package:homing/config/utils/navigation_utils.dart';
import 'package:homing/config/utils/ui_utils.dart';
import '../../../../Data/repositories/userRepository.dart';

class Profile_page extends StatefulWidget {
  const Profile_page({super.key});

  @override
  State<Profile_page> createState() => _Profile_pageState();
}

class _Profile_pageState extends State<Profile_page> {
  late Future<String?> _userNameFuture;
  late Future<String?> _userImageFuture;

  @override
  void initState() {
    super.initState();
    _userNameFuture = getname();
    _userImageFuture = getDp();
  }

  Future<String?> getname() async {
    UserRepository userRepository = UserRepository();
    String? userName = await userRepository.getUserData('firstName');
    return userName;
  }

  Future<String?> getDp() async {
    UserRepository userRepository = UserRepository();
    String? userImage = await userRepository.getUserData('userDp');
    return userImage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: getScreenHeight(context),
            width: getScreenWidth(context),
            color: Colors.black,
            child: const SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 50),
                  Padding(
                    padding: EdgeInsets.only(left: 5),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            top: getScreenHeight(context) * 0.25,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Column(
                  children: [
                    // Add your profile details here
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: FutureBuilder<String?>(
                        future: _userNameFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const CircularProgressIndicator(); // Loading indicator while fetching the user's name.
                          } else if (snapshot.hasError) {
                            return Text('Error: ${snapshot.error}'); // Error message if fetching fails.
                          } else {
                            final userName = snapshot.data ?? 'Guest'; // Display the user's name or 'Guest' if not available.
                            return Text(
                              userName,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 50,),
                    // Add a Logout button here
                    ElevatedButton(
                      onPressed: () {
                        signOut();
                      },
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: getScreenHeight(context) * 0.175, // Adjust this value to position the dp as desired
            left: getScreenWidth(context) * 0.5 - 75, // Adjust this value to position the dp as desired
            child: Container(
              height: 150,
              width: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Column(
                children: [
                  FutureBuilder<String?>(
                    future: _userImageFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator(); // Loading indicator while fetching the profile picture.
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}'); // Error message if fetching fails.
                      } else {
                        // Display the user profile picture if available, otherwise show a placeholder.
                        final userImage = snapshot.data ?? 'assets/placeholder_image.png';
                        return ClipOval(
                          child: userDp(profileImage: userImage, profileSize: 145),
                        );
                      }
                    },
                  ),
                  // Add other profile-related information widgets here
                  // For example, user's bio, interests, etc.
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void signOut(){
    AuthRepository().signOut();
    nextScreenReplace(context, const AuthChecker());
  }
}
