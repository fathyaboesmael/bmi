import 'package:flutter/material.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({
    super.key,
    required this.onPressedPlus,
    required this.infoValue,
    required this.weightOrHeight,
    required this.onPressedMinimize,
  });
  final void Function()? onPressedPlus;
  final void Function()? onPressedMinimize;
  final int infoValue;
  final String weightOrHeight;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: weightOrHeight == 'Weight'
            ? Color(0xff333244)
            : Color.fromARGB(255, 81, 82, 92),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        spacing: 15,
        children: [
          Text(
            weightOrHeight,
            style: TextStyle(
              fontSize: 24,
              fontWeight: .w300,
              color: Color(0xff8B8C9E),
            ),
          ),
          Text(
            infoValue.toString(),
            style: TextStyle(
              color: Color(0xffffffff),
              fontSize: 40,
              fontWeight: .w700,
            ),
          ),
          Row(
            mainAxisAlignment: .spaceAround,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 94, 84, 84),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: IconButton(
                  onPressed: onPressedMinimize,
                  icon: Icon(Icons.remove, color: Color(0xffffffff)),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 94, 84, 84),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: IconButton(
                  onPressed: onPressedPlus,
                  icon: Icon(Icons.add, color: Color(0xffffffff)),
                  color: Color(0xff8B8C9E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
