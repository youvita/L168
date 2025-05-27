import 'package:flutter/material.dart';
import 'package:l168/custom_icons_icons.dart';
import 'package:l168/data/model/play_model.dart';

class PlayBoardWidget extends StatelessWidget {
  final PlayModel model;
  const PlayBoardWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return model.num2?.isEmpty == true
        ? Row(
          mainAxisSize: MainAxisSize.max,
          spacing: 10,
          children: [
            SizedBox(
              width: 45,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text('${model.num1}:', style: getTextStyle()),
              ),
            ),
            Text(model.price.toStringAsFixed(0), style: getTextStyle()),
          ],
        )
        : Row(
          mainAxisSize: MainAxisSize.max,
          spacing: 10,
          children: [
            SizedBox(
              width: 45,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${model.num1}:', style: getTextStyle()),
                  Text(
                    '(${model.quantity}) ',
                    style: TextStyle(fontSize: 12, color: Colors.red),
                  ),
                  Text('${model.num2}:', style: getTextStyle()),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(model.price.toStringAsFixed(0), style: getTextStyle()),
                Row(
                  children: [
                    Text('', style: TextStyle(fontSize: 12)),
                    Icon(
                      CustomIcons.fa_long_arrow_down_thin,
                      size: 12,
                      color: Colors.red,
                    ),
                  ],
                ),
                Text(model.price.toStringAsFixed(0), style: getTextStyle()),
              ],
            ),
          ],
        );
  }

  TextStyle getTextStyle() {
    return TextStyle(
      fontSize: 15,
      color: Colors.black,
      fontWeight: FontWeight.w400,
    );
  }

}
