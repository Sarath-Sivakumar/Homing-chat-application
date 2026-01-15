import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:homing/Presentation/widgets/specialwidgets/user/user_item.dart';
import 'package:homing/Presentation/widgets/specialwidgets/user/user_dp.dart';
import '../../../Data/repositories/userRepository.dart';
import '../../../config/utils/navigation_utils.dart';
import '../../../config/utils/ui_utils.dart';
import '../../app_screens/ui_pages/chat_page.dart';

class UserList extends StatefulWidget {
  const UserList({Key? key}) : super(key: key);

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: getPhoneNumber(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        final String currentUserPhoneNumber = snapshot.data ?? '';

        return StreamBuilder<QuerySnapshot>(
          stream: UserRepository().getAllUsers(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }

            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }

            final users = snapshot.data!.docs;

            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                final profileImage = user['profile_image'] ?? '';
                final userName = user['userName'] ?? '';
                final userBio = user['bio'] ?? '';
                final userStatus = user['isOnline'] ?? '';
                final pushToken = user['fcmToken'] ?? '';
                final uid = user.id;

                if (uid != currentUserPhoneNumber) {
                  return User_item(
                    userDp: userDp(
                      profileImage: profileImage,
                      profileSize: 56,
                    ), // Pass the profile image to userDp
                    userName: userName,
                    userBio: userBio, // Pass the user bio
                    onTap: () {
                      // Handle onTap event
                      nextScreen(
                          context,
                          ChatPage(
                            recieverName: userName,
                            recieverImage: profileImage,
                            recieverID: uid, pushToken: pushToken,
                          ));
                    },
                    isOnline: userStatus,
                  );
                } else {
                  return Container();
                }
              },
            );
          },
        );
      },
    );
  }
}
