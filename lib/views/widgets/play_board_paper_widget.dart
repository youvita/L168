import 'package:flutter/material.dart';
import 'package:l168/views/widgets/play_board_widget.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

import '../../data/extensions/date_utils.dart';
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
          width: double.infinity,
          child: Wrap(
            children: [Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('យួនពេលល្ងាច', style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 25, fontWeight: FontWeight.w400)),
                Center(
                  child: ListView.builder(
                    padding: EdgeInsets.all(2),
                    scrollDirection: Axis.vertical,
                    itemCount: groupList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final item = groupList[index];
                      return Center(child: PlayBoardWidget(model: item, printerDividerSize: 0.8));
                    },
                  ),
                ),
                Card(
                  color: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(width: 0.3, color: Colors.black),
                      borderRadius: BorderRadius.all(Radius.circular(4))
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(2),
                    child: SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: Text('សរុប: ${total.toStringAsFixed(0)}', style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 20, fontWeight: FontWeight.w300)),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 1),
                Text(DateUtil.formatDateDDMMMMYYYY(DateTime.now()), style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 16, fontWeight: FontWeight.normal)),
                SizedBox(height: 1),
                Text('ពិនិត្យអោយច្បាស់ ស៊ីសងតាមកន្ទុយ', style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 15, fontWeight: FontWeight.normal)),
              ],
            )],
          ),
        ),
      ),
    );
  }
}
