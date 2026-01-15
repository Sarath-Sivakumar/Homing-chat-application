import 'package:flutter/material.dart';
import 'package:homing/Data/repositories/userRepository.dart';
import 'package:homing/Presentation/widgets/specialwidgets/user/user_dp.dart';

class AddStoryWidget extends StatelessWidget {
  const AddStoryWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ///add
      },
      child: SizedBox(
        height: 120,
        child: FutureBuilder<String?>(
          future: getProfileImage(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Column(
                children: [
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: CircularProgressIndicator(),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Add Story',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              );
            } else if (snapshot.hasError) {
              return const Center(
                child: Text('Error loading profile image'),
              );
            } else {
              final userDP = snapshot.data;

              return Column(
                children: [
                  Stack(
                    children: [
                      userDp(profileImage: userDP!, profileSize: 70),
                      const Positioned(
                        bottom: 0,
                        left: 45,
                        child: Icon(
                          Icons.add_circle_sharp,
                          color: Color(0xFF00D1FF),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Add Story',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Future<String?> getProfileImage() async {
    UserRepository userRepository = UserRepository();
    String? userDp = await userRepository.getUserData('userDp');
    return userDp;
  }
}
