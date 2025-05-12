import 'package:flutter/material.dart';

class MonthWidget extends StatelessWidget {
  const MonthWidget({
    super.key,
    required this.monthText,
    required this.isThisMonth,
  });

  final String monthText;
  final bool isThisMonth;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 70,
        width: 55,
        color: isThisMonth? Color(0x983BC3F2) : Color(0x1A3BC3F2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              monthText,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
