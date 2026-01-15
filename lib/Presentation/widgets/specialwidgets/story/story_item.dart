import 'package:flutter/material.dart';

import '../../../../config/constants/string_constants.dart';


class story_item extends StatelessWidget {
  const story_item({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.yellowAccent, width: 0),
              color: Colors.white, // Replace with your desired color
              image:  DecorationImage(
                image: NetworkImage(defaultAvatar),

                ///Add userDp dynamically
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10), // Adjust the spacing as needed
          const Text(
            'Avatar',

            /// Replace with the actual username
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
