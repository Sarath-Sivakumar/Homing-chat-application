import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:homing/Data/data_sources/api_data_source.dart';
import 'package:homing/Domain/services/localNotification.dart';
import 'package:http/http.dart';

import '../../config/constants/string_constants.dart';

class PushMessagingService {

  ///get device token
  Future<String?> getDeviceToken() async {
    await APIs.requestMessagingPermission();
    String? deviceToken = await APIs.accessToken();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Got a message whilst in the foreground!');
      log('Message data: ${message.data}');

      String? title = message.notification?.title;
      String? body = message.notification?.body;


      if (message.notification != null) {
        NotificationService().showNotification(title: title,body: body);
      }
    });
    return deviceToken;
  }

  ///update device token
  Future<void> updateToken(String userId) async {
    String? fcmToken = await getDeviceToken();
    APIs.updateToken(userId, fcmToken);
  }

  ///send push notification
  Future<void> sendPushNotification(String senderName, String receiverToken, String message) async {
    try {
      final body = {
        "to": receiverToken,
        "notification": {
          "body": message,
          "title": senderName,
          "android_channel_id" : "chats"
        }
      };

      var response = await post(
        Uri.parse('https://fcm.googleapis.com/fcm/send'),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.authorizationHeader: "key = $serverKey"
        },
        body: jsonEncode(body),
      );
      log('Response status: ${response.statusCode}');
      log('Response body: ${response.body}');
    }
    catch (e) {
      rethrow;
    }
  }

}