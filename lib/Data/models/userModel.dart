/// User model
class UserModel {
  final String? fullName;
  final String? userName;
  final String? phoneNumber;
  final String? bio;
  final String? profileImageUrl;
  final String? fcmToken;
  final bool isOnline;
  final bool isTyping;

  UserModel({
    required this.fullName,
    required this.userName,
    required this.phoneNumber,
    required this.bio,
    required this.profileImageUrl,
    required this.fcmToken,
    required this.isOnline,
    required this.isTyping
  });
}
