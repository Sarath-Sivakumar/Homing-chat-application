import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_notification_channel/flutter_notification_channel.dart';
import 'package:flutter_notification_channel/notification_importance.dart';
import 'package:homing/Domain/services/localNotification.dart';
import 'package:homing/Presentation/controllers/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  NotificationService().initNotification();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    _initializeChannel();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  _initializeChannel() async {
    var result = await FlutterNotificationChannel.registerNotificationChannel(
      description: 'For showing message notifications',
      id: 'chats',
      importance: NotificationImportance.IMPORTANCE_HIGH,
      name: 'Chats',
    );
    log('result : $result');
  }

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: AuthChecker(),
      debugShowCheckedModeBanner: false,
    );
  }
}
