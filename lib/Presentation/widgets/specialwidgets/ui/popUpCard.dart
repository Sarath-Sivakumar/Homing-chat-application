







///Update this UI









import 'package:flutter/material.dart';
import 'package:homing/Domain/services/chat_service.dart';

class PopupCard extends StatelessWidget {
  const PopupCard({
    Key? key,
    required this.messageId,
    required this.currentUser,
    required this.otherUser,
    required this.title,
    required this.optA,
    required this.optB,
  }) : super(key: key);

  final String messageId;
  final String currentUser;
  final String otherUser;
  final String title;
  final String optA;
  final String optB;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(.2),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      title,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Call the function to handle 'Yes' option
                          _handleAOption(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5.0, bottom: 20),
                          child: Text(
                            optA,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          // Call the function to handle 'No' option
                          _handleBOption(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(
                              left: 5.0, bottom: 20),
                          child: Text(
                            optB,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleAOption(BuildContext context) {
    ChatService().deleteMessage(messageId, currentUser, otherUser);
    Navigator.pop(context, true);
  }

  void _handleBOption(BuildContext context) {
    Navigator.pop(context, false);
  }
}
