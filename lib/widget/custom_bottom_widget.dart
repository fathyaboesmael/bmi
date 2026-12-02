import 'package:flutter/material.dart';

class CustomBottom extends StatelessWidget {
  const CustomBottom({
    super.key,
    required this.onPressed,
    required this.bottomText,
  });

  final void Function()? onPressed;
  final String bottomText;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 90,
      onPressed: onPressed,
      color: Color.fromARGB(255, 179, 49, 49),
      child: Text(
        bottomText,
        style: TextStyle(
          fontSize: 40,
          fontWeight: .bold,
          color: Color(0xffffffff),
        ),
      ),
    );
  }
}
