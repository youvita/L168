import 'package:flutter/material.dart';
import 'package:l168/custom_icons_icons.dart';
import 'package:l168/data/item/play_type_item.dart';

class PlayBoardWidget extends StatelessWidget {
  final PlayTypeItem model;
  final double printerDividerSize;
  const PlayBoardWidget({
    super.key,
    required this.model,
    this.printerDividerSize = 1,
  });

  @override
  Widget build(BuildContext context) {
    final o = model.model;
    return model.type == 1
        ? Text(
          model.name!,
          style: TextStyle(
            fontFamily: 'NotoSansKhmer',
            height: printerDividerSize > 1 ? 1 : 0,
            color: Colors.green,
            fontSize: 14 / printerDividerSize,
            fontWeight: FontWeight.w300,
          ),
        )
        : o?.num2?.isEmpty == true
        ? Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10 / printerDividerSize,
          children: [
            SizedBox(
              width: 45 / printerDividerSize,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text('${o!.num1}:', style: getTextStyle()),
              ),
            ),
            Text(o.price.toStringAsFixed(0), style: getTextStyle()),
          ],
        )
        : Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10 / printerDividerSize,
          children: [
            SizedBox(
              width: 45 / printerDividerSize,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${o!.num1}:', style: getTextStyle()),
                  Text(
                    '(${o.quantity}) ',
                    style: TextStyle(
                      fontSize: 12 / printerDividerSize,
                      color: Colors.red,
                      fontWeight: FontWeight.w300,
                      height: printerDividerSize > 1 ? 1 : 0,
                    ),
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
                    Text(
                      '',
                      style: TextStyle(fontSize: 12 / printerDividerSize),
                    ),
                    Icon(
                      CustomIcons.fa_long_arrow_down_thin,
                      size: 12 / printerDividerSize,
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
      fontSize: 15 / printerDividerSize,
      color: Colors.black,
      fontWeight: printerDividerSize > 1 ? FontWeight.w200 : FontWeight.w300,
      height: printerDividerSize > 1 ? 1 : 0, // If for print paper height 1 (wrap text) no space vertically
    );
  }
}
