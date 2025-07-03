import 'dart:typed_data';

import 'package:bluetooth_print_plus/bluetooth_print_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:l168/data/model/play_model.dart';
import 'package:l168/views/pages/agency/agency_page.dart';
import 'package:l168/views/widgets/play_board_paper_widget.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

import '../../data/item/play_type_item.dart';
import '../../data/printer/command_tool.dart';
import '../../data/printer/test_print_widget.dart';
import '../widgets/lottery_widget.dart';
import 'bluetooth_page.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage>
    with AutomaticKeepAliveClientMixin {

  final WidgetsToImageController controller = WidgetsToImageController();
  final WidgetsToImageController controllerSpace = WidgetsToImageController();
  static final escCommand = EscCommand();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: GridView.count(
            primary: false,
            padding: const EdgeInsets.all(20),
            crossAxisCount: 3,
            children: [
              Card(
                color: Color.fromARGB(200, 47, 193, 132),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.text_format, color: Colors.white),
                      Text(
                        "ប៉ុស្តន៍",
                        style: _getTextStyle(),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BluetoothPage()),
                );
              },
                child: Card(
                  color: Color.fromARGB(178, 60, 195, 242),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.print, color: Colors.white),
                        Text(
                          "ម៉ាសុីនព្រីន",
                          style: _getTextStyle(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _showLotteries(),
                child: Card(
                  color: Color.fromARGB(100, 244, 161, 231),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.punch_clock, color: Colors.white),
                        Text(
                          "ម៉ោងបិទ",
                          style: _getTextStyle(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AgencyPage()),
                  );
                },
                child: Card(
                  color: Color.fromARGB(189, 255, 128, 55),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.person_3, color: Colors.white),
                        Text(
                          "ភ្នាក់ងារ",
                          style: _getTextStyle(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // GestureDetector(
              //   onTap: () {
              //     _print();
              //   },
              //   child: Card(
              //     color: Color.fromARGB(100, 60, 195, 242),
              //     child: Padding(
              //       padding: const EdgeInsets.all(8.0),
              //       child: Column(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         mainAxisSize: MainAxisSize.min,
              //         children: [
              //           Icon(Icons.person_3, color: Colors.white),
              //           Text(
              //             "Test Print",
              //             style: TextStyle(fontSize: 18, color: Colors.white),
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // )
            ],
          ),
        ),
        TestPrintWidget(
          controller: controller,
          groupList: [
            PlayTypeItem(
                name: 'test',
                model: PlayModel(
                    cpid: 0,
                    num1: 'test',
                    num2: 'test',
                    price: 0,
                    quantity: 0,
                    detail: '',
                    ord: 0,
                    cnm: 'test'), type: 0
            )
          ],
          total: 1000,
        )
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;

  TextStyle _getTextStyle() {
    return TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w500);
  }

  void _showLotteries() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      builder: (BuildContext context) {
        return LotteryWidget();
      },
    );
  }

}
