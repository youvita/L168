import 'package:flutter/material.dart';
import 'package:l168/views/widgets/play_board_widget.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

import '../../data/item/play_type_item.dart';

class PlayBoardPaperWidget extends StatelessWidget {
  const PlayBoardPaperWidget({
    super.key,
    required this.controller,
    required this.groupList,
    required this.total,
  });

  final WidgetsToImageController controller;
  final List<PlayTypeItem> groupList;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      // We can't print if widget is hidden
      opacity: 0.01,
      child: WidgetsToImage(
        controller: controller,
        child: Container(
          color: Colors.white,
          width: 64,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Text(
                  'យួនពេលល្ងាច',
                  style: TextStyle(fontSize: 6, fontWeight: FontWeight.w400, height: 1),
                ),
              ),
              Center(
                child: ListView.builder(
                  padding: EdgeInsets.all(2),
                  scrollDirection: Axis.vertical,
                  itemCount: groupList.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final item = groupList[index];
                    return Center(child: PlayBoardWidget(model: item, printerDividerSize: 3));
                  },
                ),
              ),
              Container(alignment: Alignment.center,padding: EdgeInsets.all(0),margin: EdgeInsets.all(0),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87, width: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 1),
                  child: Text(
                    textAlign: TextAlign.center,
                    'សរុបៈ ${total.toStringAsFixed(0)}',
                    style: TextStyle(fontSize: 5, fontWeight: FontWeight.w400,height: 1),
                  ),
                ),
              ),
              Text(
                '31/05/2025 02:15 PM',
                style: TextStyle(fontSize: 4, fontWeight: FontWeight.w300),
              ),
              Text(
                'ពិនិត្យអោយច្បាស់ ស៊ីសងតាមកន្ទុយ',
                style: TextStyle(fontSize: 3, fontWeight: FontWeight.w300),
              ),
              Text('.', style: TextStyle(fontSize: 3, fontWeight: FontWeight.w100),)
            ],
          ),
        ),
      ),
    );
  }
}
