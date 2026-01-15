import 'package:flutter/material.dart';
import 'package:homing/Data/repositories/userRepository.dart';
import 'package:homing/Domain/services/chat_service.dart';
import 'package:homing/Presentation/widgets/list_Model/message_list.dart';
import '../../../config/utils/ui_utils.dart';
import '../../widgets/specialwidgets/chat/chatHead.dart';
import '../../widgets/specialwidgets/chat/chat_textfield.dart';

class ChatPage extends StatefulWidget {
  const ChatPage(
      {Key? key,
      required this.recieverName,
      required this.recieverImage,
      required this.recieverID,
      required this.pushToken})
      : super(key: key);

  final String recieverName;
  final String recieverImage;
  final String recieverID;
  final String pushToken;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late String currentUserId = '';
  late String? currentUserName = '';
  final ChatService _chatService = ChatService();

  @override
  void initState() {
    super.initState();
    _getUser();
    _getname();
  }

  ///SendMessage
  void sendMessage(String message) {
    _chatService.sendMessage(widget.recieverID, message, widget.pushToken,currentUserName!);
  }

  Future<void> _getUser() async {
    final String userId = await getPhoneNumber();
    setState(() {
      currentUserId = userId;
    });
  }

  ///this is making the code slow...................find alternative
  Future<void> _getname() async {
    UserRepository userRepository = UserRepository();
    String? userName = await userRepository.getUserData('userName');
    setState(() {
      currentUserName = userName;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = getScreenHeight(context);
    double blackSectionHeight = screenHeight * 0.20;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            top: 0,
            child: Container(
              height: blackSectionHeight,
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ChatHead(
                    userName: widget.recieverName,
                    profile: widget.recieverImage,
                    userId: widget.recieverID,
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            top: blackSectionHeight,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: MessageList(
                userId: currentUserId,
                otherUserId: widget.recieverID,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
              child: SizedBox(
                child: ChatTextField(
                  onSendMessage: sendMessage,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
