// import 'package:flutter/material.dart';
// import 'package:homing/Domain/services/chat_service.dart';
// import 'package:homing/Presentation/app_screens/fragment_pages/pages/search_page.dart';
// import 'package:homing/Presentation/widgets/specialwidgets/chat/chat_item.dart';
// import 'package:homing/Presentation/widgets/text_Model/clickable_text.dart';
// import 'package:homing/utils/ui_utils.dart';
//
// import '../../../utils/navigation_utils.dart';
// import '../../app_screens/ui_pages/chat_page.dart';
// import '../../../Data/models/chatUserModel.dart'; // Import the ChatUserModel
//
// class ChatList extends StatefulWidget {
//   const ChatList({Key? key}) : super(key: key);
//
//   @override
//   State<ChatList> createState() => _ChatListState();
// }
//
// class _ChatListState extends State<ChatList> {
//   final ChatService _chatService = ChatService();
//
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<List<ChatUserModel>>(
//       stream: getuserId(), // Use getuserId() as a stream
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//           final chatUsers = snapshot.data!;
//
//           return ListView.builder(
//             itemCount: chatUsers.length,
//             itemBuilder: (context, index) {
//               final user = chatUsers[index];
//               final userID = user.userId; // Use userId from ChatUserModel
//               final userDp = user.userProfile; // Use userProfile from ChatUserModel
//               final userName = user.userName; // Use userName from ChatUserModel
//
//               // Access user data using user['fieldName']
//               return Column(
//                 children: [
//                   ChatItem(
//                     userId: userID,
//                     userName: userName,
//                     userProfile: userDp,
//                     index: index,
//                     onTap: () {
//                       nextScreen(
//                         context,
//                         ChatPage(
//                           recieverName: userName,
//                           recieverImage: userDp,
//                           recieverID: userID,
//                         ),
//                       );
//                     },
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 15.0),
//                     child: Divider(
//                       color: Colors.grey.shade500,
//                       thickness: .1,
//                     ),
//                   ),
//                 ],
//               );
//             },
//           );
//         } else {
//           return Center(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Text(
//                   'No chats yet',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontFamily: 'Inter',
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(width: 5),
//                 ClickableText(
//                   ontap: () {
//                     nextScreen(context, const SearchPage());
//                   },
//                   text: 'Find people',
//                   textcolor: Colors.blue,
//                   fontsize: 16,
//                 ),
//               ],
//             ),
//           );
//         }
//       },
//     );
//   }
//
//   Stream<List<ChatUserModel>> getuserId() async* {
//     final currentUser = await getPhoneNumber();
//     yield* _chatService.getAllUsersStream(currentUser);
//   }
// }
import 'package:flutter/material.dart';
import 'package:homing/Domain/services/chat_service.dart';
import 'package:homing/Presentation/app_screens/fragment_pages/pages/search_page.dart';
import 'package:homing/Presentation/widgets/specialwidgets/chat/chat_item.dart';
import 'package:homing/Presentation/widgets/text_Model/clickable_text.dart';
import '../../../config/constants/string_constants.dart';
import '../../../config/utils/navigation_utils.dart';
import '../../../config/utils/ui_utils.dart';
import '../../app_screens/ui_pages/chat_page.dart';
import '../../../Data/models/chatUserModel.dart';

class ChatList extends StatefulWidget {
  const ChatList({Key? key}) : super(key: key);

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  final ChatService _chatService = ChatService();
  late String currentUserId;

  @override
  void initState() {
    super.initState();
    getCurrentUserId();
  }

  // Asynchronously get the current user ID
  void getCurrentUserId() async {
    currentUserId = await getPhoneNumber();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ChatUserModel>>(
      stream: getuserId(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          final chatUsers = snapshot.data!;

          return ListView.builder(
            itemCount: chatUsers.length,
            itemBuilder: (context, index) {
              final user = chatUsers[index];
              final userID = user.userId; // Use userId from ChatUserModel
              final userDp = user.userProfile; // Use userProfile from ChatUserModel
              final userName = user.userName;// Use userName from ChatUserModel
              final pushToken = user.pushToken;
              final isTyping = user.isUserTyping;

              return Column(
                children: [
                  ChatItem(
                    userId: userID,
                    userName: userName,
                    userProfile: userDp,
                    index: index,
                    onTap: () {
                      nextScreen(
                        context,
                        ChatPage(
                          recieverName: userName,
                          recieverImage: userDp,
                          recieverID: userID, pushToken: pushToken,
                        ),
                      );
                    },
                    lastMessageStream: _chatService.getLastMessageStream(
                      userID,
                      currentUserId, // Use currentUserId here
                    ), isTyping: isTyping,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Divider(
                      color: Colors.grey.shade500,
                      thickness: .1,
                    ),
                  ),
                ],
              );
            },
          );
        } else {
          return Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Text(
                  nochatsyet,
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 5),
                ClickableText(
                  ontap: () {
                    nextScreen(context, const SearchPage());
                  },
                  text: findPeople,
                  textcolor: Colors.blue,
                  fontsize: 16,
                ),
              ],
            ),
          );
        }
      },
    );
  }

  Stream<List<ChatUserModel>> getuserId() async* {
    yield* _chatService.getAllUsersStream(currentUserId);
  }
}
