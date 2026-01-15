import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:homing/Presentation/widgets/specialwidgets/chat/message_item.dart';
import '../../../Domain/services/chat_service.dart';

class MessageList extends StatelessWidget {
  MessageList({super.key, required this.userId, required this.otherUserId});

  final String userId;
  final String otherUserId;

  final ChatService _chatService = ChatService();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 100),
      child: StreamBuilder<QuerySnapshot>(
        stream: _chatService.getMessages(userId, otherUserId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Container();
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Access the list of messages from the snapshot's data
          final messages = snapshot.data?.docs ?? [];

          return ListView.builder(
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[index];

              // Pass the messageId along with other props to the MessageItem
              return MessageItem(
                doc: message,
                messageId: message.id,
                userId: userId,
                otheruserId: otherUserId,
              );
            },
          );
        },
      ),
    );
  }
}
