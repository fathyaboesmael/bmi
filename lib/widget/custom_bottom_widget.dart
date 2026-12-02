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
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 179, 49, 49),
        fixedSize: Size(.infinity, 90),
        shape: BeveledRectangleBorder(),
      ),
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
