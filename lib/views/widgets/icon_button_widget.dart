import 'package:flutter/material.dart';

import '../../data/core/colors_util.dart';

class IconButtonWidget extends StatelessWidget {
  final IconData icon;
  const IconButtonWidget({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        elevation: 0,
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
      child: Icon(size: 25, icon, color: Colors.white),
    );
  }
}
