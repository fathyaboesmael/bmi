import 'package:flutter/material.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({
    super.key,
    required this.icon,
    required this.maleOrFemale,
    required this.onTap,
    required this.isSelected,
  });
  final IconData icon;
  final String maleOrFemale;
  final void Function()? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected
              ? Color.fromARGB(255, 81, 82, 92)
              : Color(0xff333244),
          borderRadius: BorderRadius.circular(24),
        ),

        child: Column(
          children: [
            Icon(icon, size: 150, color: Color(0xffffffff)),
            Text(
              maleOrFemale,
              style: TextStyle(
                fontSize: 30,
                fontWeight: .w200,
                color: Color(0xffffffff),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
