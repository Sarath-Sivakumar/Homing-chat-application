import 'package:flutter/material.dart';
import 'package:homing/Presentation/widgets/specialwidgets/story/addto_story.dart';
import 'package:homing/Presentation/app_screens/ui_pages/story_page.dart';
import 'package:homing/Presentation/widgets/specialwidgets/story/story_item.dart';

import '../../../config/utils/navigation_utils.dart';

class StoryList extends StatelessWidget {
  const StoryList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 50,

        /// Replace with story count length
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
                padding: EdgeInsets.only(right: 8), child: AddStoryWidget());
          }
          return  Padding(
            padding:
                EdgeInsets.only(right: 0),
            child: story_item(onTap: () { _viewStory(context); },),// Adjust the spacing as needed
          );
        },
      ),
    );
  }

  void _viewStory(context) {
    nextScreen(context, const StoryPage());
  }

}
