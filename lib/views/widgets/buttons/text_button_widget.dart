import 'package:flutter/material.dart';

import '../../../data/core/colors_util.dart';

class TextButtonWidget extends StatelessWidget {
  final String text;
  final Function()? onPressed;

  const TextButtonWidget({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        tapTargetSize:
        MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            5,
          ), // <-- Radius
        ),
        backgroundColor: buttonColor,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
