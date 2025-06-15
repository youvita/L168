import 'dart:core';

import 'package:flutter/material.dart';
import 'package:l168/data/extensions/date_utils.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

import '../../views/widgets/play_board_widget.dart';
import '../item/play_type_item.dart';

class TestPrintWidget extends StatelessWidget {
  final WidgetsToImageController controller;
  final List<PlayTypeItem> groupList;
  final double total;

  const TestPrintWidget({
    super.key,
    required this.controller,
    required this.groupList,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Opacity(
          opacity: 0.01,
          child: WidgetsToImage(
            controller: controller,
            child: Container(
              color: Colors.white,
              width: 64,
              height: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('យួនពេលល្ងាច', style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 4, fontWeight: FontWeight.bold)),
                  Center(
                    child: ListView.builder(
                      padding: EdgeInsets.all(2),
                      scrollDirection: Axis.vertical,
                      itemCount: groupList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final item = groupList[index];
                        return Center(
                            child: PlayBoardWidget(model: item, printerDividerSize: 3)
                        );
                      },
                    ),
                  ),
                  Card(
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
                          child: Text('សរុប: ${total.toStringAsFixed(0)}', style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 4)),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 1),
                  Text(DateUtil.formatDateDDMMMMYYYY(DateTime.now()), style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 4)),
                  SizedBox(height: 1),
                  Text('ពិនិត្យអោយច្បាស់ ស៊ីសងតាមកន្ទុយ', style: TextStyle(fontFamily: 'NotoSansKhmer', fontSize: 3.5)),
                ],
              ),
            ),
          ),
        )
    );
  }
}