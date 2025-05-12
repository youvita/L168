import 'package:flutter/material.dart';

class DayWidget extends StatelessWidget {
  const DayWidget({
    super.key,
    required this.dayText,
    required this.dayNum,
    required this.isToday,
  });

  final String dayText;
  final String dayNum;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 70,
        width: 55,
        color: isToday? Color(0x983BC3F2) : Color(0x1A3BC3F2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dayText,
              style: TextStyle(fontSize: 12, color: Color(0xFF4d4b4b)),
            ),
            Text(
              dayNum,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
