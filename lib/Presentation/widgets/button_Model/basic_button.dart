import 'package:flutter/material.dart';

class Basic_Button extends StatelessWidget {
  final String Action_name;
  final VoidCallback? ontap;

  const Basic_Button({Key? key, required this.Action_name, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: ontap,
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100),
      ),
      splashColor: Colors.blue,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: Colors.white,
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          height: 50,
          alignment: Alignment.center,
          child: Text(
            Action_name,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ), // Set the desired splash color here
    );
  }
}
