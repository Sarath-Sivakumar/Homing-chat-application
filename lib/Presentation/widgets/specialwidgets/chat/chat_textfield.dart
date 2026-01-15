import 'package:flutter/material.dart';
import 'package:homing/Presentation/controllers/profile_controller.dart';

class ChatTextField extends StatefulWidget {
  final void Function(String message) onSendMessage;

  const ChatTextField({super.key, required this.onSendMessage});

  @override
  State<ChatTextField> createState() => _ChatTextFieldState();
}

class _ChatTextFieldState extends State<ChatTextField> {
  final TextEditingController messageController = TextEditingController();
  bool _isTyping = false;

  void _onTextChanged() {
    setState(() {
      _isTyping = messageController.text.isNotEmpty;
    });
    if (_isTyping) {
      ProfileController().setTyping();
    } else {
      ProfileController().setNotTyping();
    }
  }

  void _sendMessage() {
    final String message = messageController.text.trim();
    if (message.isNotEmpty) {
      widget.onSendMessage(message);
      messageController.clear();
    }
  }

  @override
  void initState() {
    super.initState();
    messageController.addListener(_onTextChanged);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: const TextStyle(color: Colors.black54),
      controller: messageController,
      decoration: InputDecoration(
        labelStyle: const TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.w300,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.grey, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.black54, width: 1),
        ),
        fillColor: Colors.grey.shade300,
        filled: true,
        hintText: 'Type Message',
        hintStyle: TextStyle(color: Colors.grey[500]),
        suffixIcon: GestureDetector(
          onTap: () {
            if (_isTyping) {
              // Send message
              _sendMessage();
            } else {
              // Show mic options or handle other actions when not typing
            }
          },
          child: Icon(_isTyping ? Icons.send : Icons.mic_rounded),
        ),
        prefixIcon: GestureDetector(
          onTap: () {
            // Handle other actions when the prefix icon is tapped
          },
          child: const Icon(Icons.add_circle),
        ),
      ),
    );
  }
}
