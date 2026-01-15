import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:homing/Data/models/messageModel.dart';
import 'package:homing/Presentation/controllers/message_controller.dart';
import 'package:homing/Presentation/widgets/specialwidgets/ui/popUpCard.dart';
import 'package:intl/intl.dart';

import '../../../../config/constants/string_constants.dart';

class MessageItem extends StatefulWidget {
  const MessageItem({
    Key? key,
    required this.doc,
    required this.userId,
    required this.otheruserId,
    required this.messageId,
  }) : super(key: key);

  final DocumentSnapshot doc;
  final String messageId;
  final String userId;
  final String otheruserId;

  @override
  State<MessageItem> createState() => _MessageItemState();
}

class _MessageItemState extends State<MessageItem> {
  @override
  void initState() {
    MessageController().setStatusRead(
        widget.messageId, status, widget.userId, widget.otheruserId);
    super.initState();
  }

  MessageStatus status = MessageStatus.read; // Initialize with a default value

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> data = widget.doc.data() as Map<String, dynamic>;

    final mStatus = data['status'] ?? '';

    var alignment = (data['senderId'] == widget.userId)
        ? Alignment.centerRight
        : Alignment.centerLeft;

    var bubbleColor = (alignment == Alignment.centerRight)
        ? (mStatus == 2)
            ? Colors.blue
            : Colors.lightBlueAccent
        : Colors.grey.shade300;

    var borderRadius = (alignment == Alignment.centerRight)
        ? BorderRadius.circular(12).copyWith(topRight: Radius.zero)
        : BorderRadius.circular(12).copyWith(topLeft: Radius.zero);

    Timestamp timestamp = data['timestamp'] as Timestamp;
    DateTime dateTime = timestamp.toDate();
    DateTime now = DateTime.now();
    String formattedTime = DateFormat.jm().format(dateTime);
    String formattedDate = (dateTime.day == now.day &&
            dateTime.month == now.month &&
            dateTime.year == now.year)
        ? 'Today'
        : DateFormat('dd MMM, yyyy').format(dateTime);

    return GestureDetector(
      onLongPress: () {
        (alignment == Alignment.centerRight)
        ? showDialog(
          context: context,
          builder: (context) => PopupCard(
            messageId: widget.messageId,
            currentUser: widget.userId,
            otherUser: widget.otheruserId,
            title: deleteMessage,
            optA: delete,
            optB: cancel,
          ),
        )
        :
        null;
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5.0),
        child: Column(
          children: [
            const SizedBox(height: 5),
            if (dateTime.day != now.day ||
                dateTime.month != now.month ||
                dateTime.year != now.year)
              Text(
                formattedDate,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            Row(
              mainAxisAlignment: (alignment == Alignment.centerRight)
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Container(
                    margin: (alignment == Alignment.centerRight)
                        ? const EdgeInsets.only(top: 8, bottom: 8, left: 50)
                        : const EdgeInsets.only(top: 8, bottom: 8, right: 50),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: bubbleColor,
                      borderRadius: borderRadius,
                    ),
                    child: Column(
                      crossAxisAlignment: (alignment == Alignment.centerRight)
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['message'],
                          style: TextStyle(
                            color: (alignment == Alignment.centerRight)
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 5),
              ],
            ),
            Container(
              alignment: alignment,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Text(
                  formattedTime,
                  style: const TextStyle(color: Colors.black54, fontSize: 9),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
