import 'package:cloud_firestore/cloud_firestore.dart';

/// Message Model
class Message {
  final String message;
  final Timestamp timestamp;
  final String senderId;
  final String recipientId;
  final MessageStatus status;

  Message({
    required this.message,
    required this.timestamp,
    required this.senderId,
    required this.recipientId,
    required this.status,
  });

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      message: map['message'],
      timestamp: map['timestamp'],
      senderId: map['senderId'],
      recipientId: map['recipientId'],
      status: MessageStatus.values[map['status']],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'timestamp': timestamp,
      'senderId': senderId,
      'recipientId': recipientId,
      'status': status.index,
    };
  }
}

enum MessageStatus {
  sent,
  received,
  read,
}
