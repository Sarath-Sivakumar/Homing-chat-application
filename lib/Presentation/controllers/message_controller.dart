import 'package:homing/Domain/services/chat_service.dart';

import '../../Data/models/messageModel.dart';

class MessageController {
  final ChatService chatService = ChatService();

  ///UPDATES MESSAGE STATUSES

  ///Set message status to read
  void setStatusRead(
    String messageId,
    MessageStatus status,
    String currentuserId,
    String userId,
  ) {
    chatService.updateMessageStatus(messageId, status, currentuserId, userId);
  }

  ///Convert an int to MessageStatus enum
  MessageStatus getMessageStatusFromInt(int status) {
    switch (status) {
      case 1:
        return MessageStatus.received;
      case 2:
        return MessageStatus.read;
      // Add other cases
      default:
        return MessageStatus.received;
    }
  }
}
