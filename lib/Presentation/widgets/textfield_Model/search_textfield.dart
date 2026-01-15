import 'package:flutter/material.dart';

class Search_Bar extends StatelessWidget {
  const Search_Bar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black
            .withOpacity(.3), // Updated color to a darker shade of grey
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        children: [
          Icon(Icons.search,color: Colors.white),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                hintText: 'Find people',
                hintStyle: TextStyle(color: Colors.white),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
