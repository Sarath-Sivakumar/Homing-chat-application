import 'dart:developer';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../config/utils/func_utils.dart';
import '../models/chatUserModel.dart';
import '../models/messageModel.dart';

class APIs {
  //for authentication
  static FirebaseAuth auth = FirebaseAuth.instance;

  //for accessing firebase cloud firestore database
  static FirebaseFirestore firestore = FirebaseFirestore.instance;

  //for accessing firebase cloud firestore
  static FirebaseStorage storage = FirebaseStorage.instance;

  //for accessing firebase messaging service
  static FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

  /// Check if the current user is signed in
  Future<bool> checkUserSignInStatus() async {
    try {
      final User? currentUser = auth.currentUser;
      return currentUser != null;
    } catch (e) {
      return false;
    }
  }

  ///Sign-out User
  void signOut(){
    auth.signOut();
  }

  ///Request messaging permission
  static Future<void> requestMessagingPermission() async {
    await firebaseMessaging.requestPermission();
  }

  ///Request token
  static Future<String?> accessToken() async {
    try {
      return await firebaseMessaging.getToken();
    } catch (e) {
      log('device token error: $e');
    }
    return null;
  }

  ///Update token
  static Future<void> updateToken(String userId, String? fcmToken) async {
    try {
      await firestore
          .collection('users')
          .doc(userId)
          .update({'fcmToken': fcmToken});
    } catch (e) {
      rethrow;
    }
  }

  ///This section comes bw userRepo and firestore instance

  /// Save user data with phone number as document ID
  Future<DocumentReference> saveuser(Map<String, dynamic> userData) async {
    final phoneNumber = userData['phoneNumber'];
    final userDocRef = firestore.collection('users').doc(phoneNumber);
    await userDocRef.set(userData);
    return userDocRef;
  }

  /// Upload image to Firebase Storage
  Future<String> uploadImage(String imageName, Uint8List imageBytes) async {
    final storageRef = storage.ref().child('profile_images/$imageName');
    final uploadTask = storageRef.putData(imageBytes);
    final TaskSnapshot uploadSnapshot = await uploadTask;
    final imageUrl = await uploadSnapshot.ref.getDownloadURL();
    return imageUrl;
  }

  /// Retrieve currentUserDoc (should optimise)
  Future<DocumentSnapshot<Map<String, dynamic>>?> getCurrentUser(String currentUserId) async {
    final CollectionReference usersCollection = firestore.collection('users');

    try {
      final DocumentSnapshot<Object?> snapshot =
          await usersCollection.doc(currentUserId).get();
      if (snapshot.exists) {
        // User document found
        return snapshot as DocumentSnapshot<Map<String, dynamic>>;
      } else {
        // User document does not exist
        return null;
      }
    } catch (e) {
      // Error occurred while retrieving user document
      return null;
    }
  }

  /// Retrieve otherUserDoc (should optimise)
  Stream<DocumentSnapshot<Object?>> getuserById(String userId) {
    final CollectionReference usersCollection = firestore.collection('users');
    try {
      return usersCollection.doc(userId).snapshots();
    } catch (e) {
      // Error occurred while retrieving user document
      return const Stream.empty();
    }
  }

  /// Show User's list(all users)
  Stream<QuerySnapshot<Map<String, dynamic>>> getallUsers() {
    return firestore.collection('users').snapshots();
  }

  /// All the functions down below handle data from and to chatroom's and app instance

  ///send messages
  Future<void> sendMessageToChatRoom(String chatRoomId, String messageId,
      Map<String, dynamic> messageData) async {
    try {
      await firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('messages')
          .doc(messageId)
          .set(messageData);
    } catch (e) {
      rethrow;
    }
  }

  ///get all messages from a chatroom document(chat-room-id passed)
  Stream<QuerySnapshot<Map<String, dynamic>>> getChatRoomMessages(
      String chatRoomId) {
    return firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  ///when new chat-room doc created participants collection is created to map users
  Future<void> addParticipantsToChatRoom(
      String chatRoomId, String currentUserId, String otherUserId) async {
    try {
      await firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('participants')
          .doc(currentUserId)
          .set({
        'senderId': currentUserId,
        'recipientId': otherUserId,
      });
    } catch (e) {
      rethrow;
    }
  }

  /// For updating message status
  Future<void> updateMessageStatus(String messageId, MessageStatus status,
      String currentUserId, String chatRoomId) async {
    try {
      // Retrieve the message document
      DocumentSnapshot messageSnapshot = await firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('messages')
          .doc(messageId)
          .get();

      final data = messageSnapshot.data() as Map<String, dynamic>;
      // Check if the message exists and it was sent by the other user
      if (messageSnapshot.exists && data['recipientId'] == currentUserId) {
        // Update the status
        await firestore
            .collection('chat_rooms')
            .doc(chatRoomId)
            .collection('messages')
            .doc(messageId)
            .update({'status': status.index});
      }
    } catch (e) {
      rethrow;
    }
  }

  ///for deleting a message(messageId passed)
  Future<void> deleteMessage(
      String chatRoomId, String messageId, String currentUserId) async {
    try {
      await firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('messages')
          .doc(messageId)
          .delete();
    } catch (e) {
      rethrow;
    }
  }

  ///stream for fetching last message of a chat-room(by sorting with timestamp)
  // Stream<QueryDocumentSnapshot?> getLastMessage(String chatRoomId) {
  //   return firestore
  //       .collection('chat_rooms')
  //       .doc(chatRoomId)
  //       .collection('messages')
  //       .orderBy('timestamp', descending: true)
  //       .limit(1)
  //       .snapshots()
  //       .map((messagesSnapshot) {
  //     if (messagesSnapshot.docs.isNotEmpty) {
  //       return messagesSnapshot.docs.first;
  //     } else {
  //       return null;
  //     }
  //   });
  // }

  Stream<QueryDocumentSnapshot?> getLastMessage(
      String currentUserId, String otherUserId) {
    String chatRoomId = chatRoomIdGenerator(currentUserId, otherUserId);
    return firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .snapshots()
        .map((messagesSnapshot) {
      if (messagesSnapshot.docs.isNotEmpty) {
        return messagesSnapshot.docs.first;
      } else {
        return null;
      }
    });
  }

  ///stream for fetching all users the current user have chat-room with(this code is messy should update)
  Stream<List<ChatUserModel>> getAllUsers(String currentUserId) {
    return firestore
        .collection('users')
        .snapshots()
        .asyncMap((usersSnapshot) async {
      final users = usersSnapshot.docs;

      List<ChatUserModel> chattingUsers = [];

      for (var user in users) {
        final userId = user.id;
        final String chatRoomId = chatRoomIdGenerator(currentUserId, userId);

        // Check if the current user or the other user has sent messages
        bool hasMessages = false;

        // Check if the current user has sent messages
        var senderSnapshot = await firestore
            .collection('chat_rooms')
            .doc(chatRoomId)
            .collection('participants')
            .where('senderId', isEqualTo: currentUserId)
            .limit(1)
            .get();

        if (senderSnapshot.docs.isNotEmpty) {
          hasMessages = true;
        }

        // Check if the current user has received messages
        var recipientSnapshot = await firestore
            .collection('chat_rooms')
            .doc(chatRoomId)
            .collection('participants')
            .where('recipientId', isEqualTo: currentUserId)
            .limit(1)
            .get();

        if (recipientSnapshot.docs.isNotEmpty) {
          hasMessages = true;
        }

        // If there are messages between the users, get the last message timestamp
        DateTime lastMessageTimestamp =
            DateTime(2000); // Some initial value for sorting purposes

        if (hasMessages) {
          final messageSnapshot = await firestore
              .collection('chat_rooms')
              .doc(chatRoomId)
              .collection('messages')
              .orderBy('timestamp', descending: true)
              .limit(1)
              .get();

          if (messageSnapshot.docs.isNotEmpty) {
            final messageData = messageSnapshot.docs[0].data();
            final timestamp = messageData['timestamp'] as Timestamp;
            lastMessageTimestamp = timestamp.toDate();
          }

          // Extract other user details
          final userName = user['userName'] ?? '';
          final userProfile = user['profile_image'] ?? '';
          final isTyping = user['isTyping'] ?? false;
          final pushToken = user['fcmToken'] ?? '';

          final chatUser = ChatUserModel(
            userId: userId,
            userName: userName,
            userProfile: userProfile,
            lastMessageTimestamp: lastMessageTimestamp,
            isUserTyping: isTyping,
            pushToken: pushToken,
          );

          chattingUsers.add(chatUser);
        }
      }

      // // Sort the chat users based on the last message timestamp in descending order
      // chattingUsers.sort(
      //         (a, b) => b.lastMessageTimestamp.compareTo(a.lastMessageTimestamp));

      return chattingUsers;
    });
  }
}
