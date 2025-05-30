import 'package:flutter/material.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

class PlayBoardPaperWidget extends StatelessWidget {
  const PlayBoardPaperWidget({super.key, required this.controller});

  final WidgetsToImageController controller;

  @override
  Widget build(BuildContext context) {
    return Opacity( // We can't print if widget is hidden
      opacity: 0.01,
      child: WidgetsToImage(
        controller: controller,
        child: Container(
          color: Colors.white,
          width: 64,
          child: Column(
          mainAxisSize: MainAxisSize.min,
            children: [Center(
              child: Text(
                'យួនពេលល្ងាច',
                style: TextStyle(fontSize: 7, fontWeight: FontWeight.w400),
              ),
            )],
          ),
        ),
      ),
    );
  }
}
