import 'package:flutter/material.dart';
import 'package:homing/Presentation/widgets/list_Model/Story_list.dart';
import 'package:homing/Presentation/widgets/list_Model/chats_list.dart';
import 'package:homing/Presentation/widgets/text_Model/welcome_text.dart';

import '../../../../config/utils/ui_utils.dart';

class Messages_page extends StatelessWidget {
  const Messages_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: getScreenHeight(context),
            width: getScreenWidth(context),
            color: Colors.black,
            child:  const SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 50),
                  Padding(
                    padding: EdgeInsets.only(left: 5),
                    child: WelcomeMessage(),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: StoryList(),
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            top: getScreenHeight(context) * 0.30,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.only(top: 1),
                child: ChatList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
