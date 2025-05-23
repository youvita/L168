import 'package:flutter/material.dart';
import 'package:l168/data/model/channel_model.dart';

import '../../data/core/colors_util.dart';

class ChannelWidget extends StatelessWidget {
  const ChannelWidget({
    super.key,
    required this.model,
    required this.onPressed
  });

  final ChannelModel model;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: TextButton(
        onPressed: model.display? onPressed : null,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          tapTargetSize:
          MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              5,
            ), // <-- Radius
          ),
          backgroundColor: buttonColor,disabledBackgroundColor: Colors.grey,
        ),
        child: Text(
          model.cnm,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
