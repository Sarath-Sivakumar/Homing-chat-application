import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homing/Data/models/userModel.dart';

import '../../config/utils/ui_utils.dart';
import '../data_sources/api_data_source.dart';

class UserRepository {

  /// Save UserData
  Future<String> saveUser(UserModel user, Uint8List file) async {
    try {
      final userData = {
        'fullName': user.fullName,
        'userName': user.userName,
        'bio': user.bio,
        'phoneNumber': user.phoneNumber,
        'fcmToken': user.fcmToken,
        'isOnline': user.isOnline,
        'isTyping': user.isTyping
      };

      final userDoc = await APIs().saveuser(userData);
      final imageName = '${userDoc.id}.jpg';
      final imageUrl = await APIs().uploadImage(imageName, file);

      // Update the user document in Firestore with the image URL
      await userDoc.update({'profile_image': imageUrl});
      return 'Data saved successfully';
    } catch (e) {
      return 'Failed to save data: $e';
    }
  }

  /// Get Currentuser data by ID
  Future<String?> getUserData(String dataID) async {
    String userId = await getPhoneNumber();
    DocumentSnapshot<Map<String, dynamic>>? userSnap =
        await APIs().getCurrentUser(userId);

    if (userSnap != null && dataID == 'userDp') {
      // Profile image URL retrieved
      String profileImage = userSnap.data()!['profile_image'];
      return profileImage;
    }

    if (userSnap != null && dataID == 'userBio') {
      // User bio retrieved
      String userBio = userSnap.data()!['bio'];
      return userBio;
    }

    if (userSnap != null && dataID == 'userName') {
      // User bio retrieved
      String userName = userSnap.data()!['userName'];
      return userName;
    }

    if (userSnap != null && dataID == 'firstName') {
      // Retrieve full name from the document data
      String fullName = userSnap.data()!['fullName'];
      // Split the full name into first name and last name
      List<String> nameParts = fullName.split(' ');
      // Retrieve the first name
      String firstName = nameParts.isNotEmpty ? nameParts[0] : '';
      return firstName;
    }

    return null; // User document not found or profile image URL is null
  }

  /// Get all users as a stream
  Stream<QuerySnapshot<Map<String, dynamic>>> getAllUsers() {
    return APIs().getallUsers();
  }

  ///Update onlineStatus (TRUE)
  Future<void> changeOnlineStatusTrue(String userId) async {
    try {
      final userDoc = await APIs().getCurrentUser(userId);
      if (userDoc != null) {
        await userDoc.reference.update({'isOnline': true});
      }
    } catch (e) {
      rethrow;
    }
  }

  ///Update onlineStatus (FALSE)
  Future<void> changeOnlineStatusFalse(String userId) async {
    try {
      final userDoc = await APIs().getCurrentUser(userId);
      if (userDoc != null) {
        await userDoc.reference.update({'isOnline': false});
      }
    } catch (e) {
      rethrow;
    }
  }

  ///Update typingStatus (TRUE)
  Future<void> changeTypingStatusTrue(String userId) async {
    try {
      final userDoc = await APIs().getCurrentUser(userId);
      if (userDoc != null) {
        await userDoc.reference.update({'isTyping': true});
      }
    } catch (e) {
      rethrow;
    }
  }

  ///Update typingStatus (FALSE)
  Future<void> changeTypingStatusFalse(String userId) async {
    try {
      final userDoc = await APIs().getCurrentUser(userId);
      if (userDoc != null) {
        await userDoc.reference.update({'isTyping': false});
      }
    } catch (e) {
      rethrow;
    }
  }

  ///Get single user(other than Current)
  Stream<DocumentSnapshot<Object?>> getUserById(String userId) {
    return APIs().getuserById(userId);
  }
}
