///Model for chatUser
class ChatUserModel {
  final String userId;
  final String userName;
  final String userProfile;
  final String pushToken;
  final bool isUserTyping;
  final DateTime lastMessageTimestamp;

  ChatUserModel({
    required this.userId,
    required this.userName,
    required this.userProfile,
    required this.pushToken,
    required this.isUserTyping,
    required this.lastMessageTimestamp,
  });
}