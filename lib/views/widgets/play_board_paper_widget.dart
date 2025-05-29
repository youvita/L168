import 'package:flutter/material.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

class PlayBoardPaperWidget extends StatelessWidget {
  const PlayBoardPaperWidget({super.key, required this.controller});

  final WidgetsToImageController controller;

  @override
  Widget build(BuildContext context) {
    return WidgetsToImage(
      controller: controller,
      child: Container(
        color: Colors.white,
        width: 64,
        child: Center(
          child: Text(
            'យួនពេលល្ងាច',
            style: TextStyle(fontSize: 7, fontWeight: FontWeight.w400),
          ),
        ),
      ),
    );
  }
}
