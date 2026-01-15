import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:homing/Data/models/messageModel.dart';
import 'package:homing/Presentation/controllers/message_controller.dart';
import 'package:homing/Presentation/widgets/specialwidgets/user/user_dp.dart';
import 'package:intl/intl.dart';

import '../../../../config/constants/string_constants.dart';

class ChatItem extends StatefulWidget {
  const ChatItem({
    Key? key,
    required this.index,
    required this.onTap,
    required this.userName,
    required this.userProfile,
    required this.userId,
    required this.isTyping,
    required this.lastMessageStream,
  }) : super(key: key);

  final int index;
  final String userName;
  final String userProfile;
  final String userId;
  final bool isTyping;
  final VoidCallback onTap;
  final Stream<QueryDocumentSnapshot?> lastMessageStream;

  @override
  State<ChatItem> createState() => _ChatItemState();
}

class _ChatItemState extends State<ChatItem> {
  String lastMessage = '';
  String lastMessageTime = '';
  String lastMessageSender = '';
  MessageStatus lastMessageStatus = MessageStatus.received;

  @override
  void initState() {
    super.initState();
    getLastMessage();
  }

  void getLastMessage() {
    widget.lastMessageStream.listen((messageSnapshot) {
      if (messageSnapshot != null) {
        final messageData = messageSnapshot.data() as Map<String, dynamic>?;
        final timestamp = messageData?['timestamp'] as Timestamp?;
        final lastMessageTimestamp =
            timestamp != null ? DateFormat.jm().format(timestamp.toDate()) : '';
        setState(() {
          lastMessage = messageData?['message'] ?? '';
          lastMessageTime = lastMessageTimestamp;
          lastMessageSender = messageData?['senderId'] ?? '';

          final int status = messageData?['status'] ?? 1;
          lastMessageStatus =
              MessageController().getMessageStatusFromInt(status);
        });
      } else {
        // If no last message found, reset the variables or handle it as desired
        setState(() {
          lastMessage = '';
          lastMessageTime = '';
          lastMessageSender = '';
          lastMessageStatus = MessageStatus.received;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4.0),
        child: Card(
          elevation: 0,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 15, bottom: 2, top: 2),
                child: userDp(
                  profileImage: widget.userProfile,
                  profileSize: 56,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.userName,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    (!widget.isTyping)
                        ? (lastMessageSender == widget.userId)
                            ? (lastMessageStatus == MessageStatus.read)
                                ? Text(
                                    lastMessage,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        TextStyle(color: Colors.grey.shade600),
                                  )
                                : Text(
                                    lastMessage,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )
                            : Text(
                                lastMessage,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.grey.shade600),
                              )
                        : Text(typing,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                            ))
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Center(
                    child: Text(
                      lastMessageTime,
                      style: const TextStyle(
                          fontWeight: FontWeight.w400, fontSize: 10),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  (lastMessage.isNotEmpty)
                      ? (lastMessageSender != widget.userId)
                          ? (lastMessageStatus != MessageStatus.read)
                              ? const Icon(Icons.check,
                                  color: Colors.grey, size: 16)
                              : const Icon(Icons.check_circle,
                                  color: Colors.blue, size: 16)
                          : (lastMessageStatus == MessageStatus.read)
                              ? Container()
                              : Container(
                                  width: 16,
                                  height: 16,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.blue,
                                  ),
                                )
                      : Container()
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
