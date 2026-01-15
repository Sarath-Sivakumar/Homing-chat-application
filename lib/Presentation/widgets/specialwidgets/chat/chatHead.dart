import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:homing/Data/repositories/userRepository.dart';
import 'package:homing/Presentation/widgets/specialwidgets/user/user_dp.dart';

class ChatHead extends StatelessWidget {
  const ChatHead({
    Key? key,
    required this.userName,
    required this.profile,
    required this.userId,
  }) : super(key: key);

  final String userName;
  final String profile;
  final String userId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Object?>>(
      stream: UserRepository().getUserById(userId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        if (!snapshot.hasData) {
          return const CircularProgressIndicator();
        }

        final userSnapshot = snapshot.data;
        final userData = userSnapshot?.data() as Map<String, dynamic>?;
        final isOnline = userData?['isOnline'] ?? '';
        final isTyping = userData?['isTyping'] ?? '';

        return SizedBox(
          height: 100,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
            child: Row(
              children: [
                userDp(
                  profileImage: profile,
                  profileSize: 56,
                ),
                const SizedBox(width: 15),
                SizedBox(
                  height: 62,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      isOnline
                          ? isTyping
                              ? const Text(
                                  'Typing...',
                                  style: TextStyle(
                                      color: Colors.lightBlueAccent, fontSize: 12),
                                )
                              : const Text(
                                  'Online',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12),
                                )
                          : const Text(
                              'Offline',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 12),
                            ),
                    ],
                  ),
                ),
                const Expanded(child: SizedBox()),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_vert,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
