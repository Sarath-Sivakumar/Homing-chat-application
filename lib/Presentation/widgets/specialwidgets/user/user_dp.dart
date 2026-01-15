import 'package:flutter/material.dart';

class userDp extends StatelessWidget {
  const userDp({super.key, required this.profileImage, required this.profileSize});

  final double profileSize;
  final String profileImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: profileSize,
      height: profileSize,
      decoration:   ShapeDecoration(
        color: Colors.blue,
        image: DecorationImage(
          image: NetworkImage(
            profileImage,
          ),
          fit: BoxFit.cover,
        ),
        shape: const OvalBorder(),
      ),
    );
  }
}
