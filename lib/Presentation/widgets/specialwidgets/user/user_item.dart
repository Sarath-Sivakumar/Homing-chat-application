import 'package:flutter/material.dart';

class User_item extends StatelessWidget {
  const User_item(
      {Key? key,
      required this.userDp,
      required this.userName,
      required this.onTap,
      required this.userBio,
      required this.isOnline})
      : super(key: key);

  final Widget userDp;
  final String userBio;
  final String userName;
  final bool isOnline;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 400,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Card(
            color: Colors.grey.shade50,
            elevation: .1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // Set the border radius
            ),
            child: Row(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: userDp,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      userBio,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.w400, fontSize: 12),
                    ),
                  ],
                ),
                const Expanded(child: SizedBox()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Container(
                    width: 12, // Adjust the size of the circle as needed
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isOnline ? Colors.lightGreen : Colors.transparent, // Set the desired color or make it transparent
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
