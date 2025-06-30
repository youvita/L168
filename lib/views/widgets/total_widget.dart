import 'package:flutter/material.dart';

class TotalWidget extends StatelessWidget {
  const TotalWidget({
    super.key,
    required this.text,
    required this.total,
    required this.amount,
  });

  final String text;
  final double total;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: Color(0x1A3BC3F2),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: TextStyle(fontSize: 15, color: Color(0xFF4d4b4b)),
              ),
              Text(
                '${total.toStringAsFixed(0)}៛',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '($amount)',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
