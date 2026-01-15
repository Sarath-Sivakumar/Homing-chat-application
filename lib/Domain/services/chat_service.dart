import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:homing/Domain/services/pushNotification.dart';
import 'package:intl/intl.dart';

import '../../Data/data_sources/api_data_source.dart';
import '../../Data/models/chatUserModel.dart';
import '../../Data/models/messageModel.dart';
import '../../config/utils/func_utils.dart';
import '../../config/utils/ui_utils.dart';

class ChatService {
  ///create object of data-source
  final APIs _api = APIs();
  final PushMessagingService _fmessaging = PushMessagingService();

  ///for sending message
  Future<void> sendMessage(String receiverID, String messageText, String receiverToken, String senderName) async {
    final String currentUserId = await getPhoneNumber();
    final Timestamp timestamp = Timestamp.now();
    DateTime dateTime = timestamp.toDate();
    String formattedDateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);

    Message message = Message(
      timestamp: timestamp,
      senderId: currentUserId,
      recipientId: receiverID,
      message: messageText,
      status: MessageStatus.sent,
    );

    String chatRoomId = chatRoomIdGenerator(currentUserId, receiverID);
    String docId = '$currentUserId-to-$receiverID($formattedDateTime)';

    await _api.sendMessageToChatRoom(chatRoomId, docId, message.toMap());
    await _fmessaging.sendPushNotification(senderName, receiverToken, messageText);
    await _api.addParticipantsToChatRoom(chatRoomId, currentUserId, receiverID);
  }

  ///stream for receiving message
  Stream<QuerySnapshot> getMessages(String userId, String otherUserId) {
    String chatRoomId = chatRoomIdGenerator(userId, otherUserId);
    return _api.getChatRoomMessages(chatRoomId);
  }

  ///stream for fetching last message
  Stream<QueryDocumentSnapshot?> getLastMessageStream(String otherUserId, String currentUserId) {
    return _api.getLastMessage(currentUserId,otherUserId);
  }

  ///stream for fetching all-users(current-user-id passed)
  Stream<List<ChatUserModel>> getAllUsersStream(String currentUserId) {
    return _api.getAllUsers(currentUserId);
  }

  ///for updating message status
  Future<void> updateMessageStatus(String messageId, MessageStatus status, String currentUserId, String userId) async {
    String chatRoomId = chatRoomIdGenerator(currentUserId, userId);
    await _api.updateMessageStatus(messageId,status,currentUserId,chatRoomId);
  }

  ///for deleting message document
  Future<void> deleteMessage(String messageId, String currentUserId, String userId) async {
    String chatRoomId = chatRoomIdGenerator(currentUserId, userId);
    await _api.deleteMessage(chatRoomId, messageId, currentUserId);
  }
}
