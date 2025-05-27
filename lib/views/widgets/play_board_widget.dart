import 'package:flutter/material.dart';
import 'package:l168/custom_icons_icons.dart';
import 'package:l168/data/item/play_type_item.dart';

class PlayBoardWidget extends StatelessWidget {
  final PlayTypeItem model;
  const PlayBoardWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final o = model.model;
    return model.type == 1 ?
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        model.name!,
        style: TextStyle(
          color: Colors.green,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ) : o?.num2?.isEmpty == true
        ? Row(
          mainAxisSize: MainAxisSize.max,
          spacing: 10,
          children: [
            SizedBox(
              width: 45,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text('${o!.num1}:', style: getTextStyle()),
              ),
            ),
            Text(o.price.toStringAsFixed(0), style: getTextStyle()),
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
                  Text('${o!.num1}:', style: getTextStyle()),
                  Text(
                    '(${o.quantity}) ',
                    style: TextStyle(fontSize: 12, color: Colors.red),
                  ),
                  Text('${o.num2}:', style: getTextStyle()),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(o.price.toStringAsFixed(0), style: getTextStyle()),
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
                Text(o.price.toStringAsFixed(0), style: getTextStyle()),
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
