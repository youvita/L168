import 'dart:collection';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:bluetooth_print_plus/bluetooth_print_plus.dart' hide Alignment;
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/core/colors_util.dart';
import 'package:l168/data/extensions/string_util.dart';
import 'package:l168/data/core/toast_util.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/item/play_type_item.dart';
import 'package:l168/data/model/channel_model.dart';
import 'package:l168/data/model/home_model.dart';
import 'package:l168/data/model/lottery_model.dart';
import 'package:l168/views/widget_tree.dart';
import 'package:l168/views/widgets/channel_widget.dart';
import 'package:l168/views/widgets/icon_button_widget.dart';
import 'package:l168/views/widgets/play_board_paper_widget.dart';
import 'package:l168/views/widgets/buttons/text_button_widget.dart';
import 'package:provider/provider.dart';
import 'package:widgets_to_image/widgets_to_image.dart';
import '../../custom_icons_icons.dart';
import '../../data/model/home.dart';
import '../../data/model/lottery_play_req.dart';
import '../../data/model/play_model.dart';
import '../../data/printer/command_tool.dart';
import '../widgets/play_board_widget.dart';
import '../widgets/text_field_widget.dart';

class PlayPage extends StatefulWidget {
  final void Function() onDataChanged;
  const PlayPage({super.key, required this.onDataChanged});

  @override
  State<PlayPage> createState() => _PlayPageState();
}

class _PlayPageState extends State<PlayPage> {
  final widgetTree = WidgetTree();
  final controller = WidgetsToImageController();
  final lotteryItems = List<PopupMenuItem<int>>.empty(growable: true);
  final channelsInfo = HashMap<int, List<ChannelModel>?>();
  LotteryModel? selectedLottery;
  ChannelModel? selectedChannel;

  final controllerNum1 = TextEditingController();
  final controllerNum2 = TextEditingController();
  final controllerAmt = TextEditingController();
  final _focusNum1 = FocusNode();
  final _focusNum2 = FocusNode();
  final _focusAmt1 = FocusNode();
  final _focusAmt2 = FocusNode();

  late var isIterate = false;

  @override
  void initState() {
    _focusNum1.requestFocus();
    _getLotteries();
    super.initState();
  }

  late List<LotteryModel> lotteries;

  void _getLotteries() {
    restClient.getLotteries().then((res) {
      //final data = ResultResModel.fromJson(value.data);
      //final data = List<ResultResModel>.from(jsonDecode(value.data));
      lotteries = res.data!;
      //storage.setLotteries(lotteries);
      for (var lottery in lotteries) {
        if (selectedLottery == null && _checkLotteryTime(lottery)) {
          setState(() {
            selectedLottery = lottery;
          });
        }

        _getChannels(lottery.lid);
        final item = PopupMenuItem(
          value: lottery.lid,
          child: Center(
            child: Text(
              lottery.lnm,
              style: TextStyle(
                color: _checkLotteryTime(lottery) ? appColor : Colors.grey,
              ),
            ),
          ),
        );
        lotteryItems.add(item);
      }
    });
  }

  void _getChannels(int lid) {
    restClient.getChannelByLotteryId(lid).then((res) {
      channelsInfo.putIfAbsent(lid, () => res.data);

      if (selectedLottery != null) {
        refreshMultiply(channelsInfo[selectedLottery!.lid]!);
      }
    });
  }

  void saveAndPrint() {
    List<PlayModel> listPlayModel = [];
    //var total = 0.0
    int ord = 0;
    for (var item in groupList) {
      if (item.type == 2) {
        ord++;
        final obj = item.model;
        obj?.ord = ord;
        listPlayModel.add(obj!);
      }
    }
    if (selectedLottery != null) {
      if (total > 0) {
        final req = LotteryPlayReq(
          lid: selectedLottery!.lid,
          total: total,
          data: listPlayModel,
        );
        restClient.lotteryPlay(req).then((value) {
          if(value.succeed == true) {
            _print();
            Provider.of<HomeNotifier>(context, listen: false).add(
              HomeModel(
                lnm: selectedLottery!.lnm,
                total: total,
                pid: value.data!.pid,
                created: value.data!.date,
                repay: false,
                data: listPlayModel,
              ),
            );
          } else {
            _showDisableAccountMsg(value.message);
          }
        });
      } else {
        toast("សូមបញ្ចូលទិន្នន័យ");
      }
    }
  }

  void _showDisableAccountMsg(String? message) {
    AwesomeDialog(
      context: context,
      headerAnimationLoop: false,
      dialogType: DialogType.noHeader,
      title: 'គណនីត្រូវបានបីទ',
      desc: '$message',
      btnOkOnPress: () {},
      btnOkIcon: Icons.check_circle,
    ).show();
  }

  void refreshMultiply(List<ChannelModel> list) {
    for (var item in list) {
      multiply2Digit[item.cpid] = item.digit2;
      multiply3Digit[item.cpid] = item.digit3;
      multiply4Digit[item.cpid] = item.digit4;
    }
  }

  void _showPopupMenu(Offset offset) async {
    double left = offset.dx;
    double top = offset.dy;
    await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(left * 0.8, top * 1.5, left, 0),
      items: lotteryItems,
      elevation: 8.0,
    ).then((value) {
      final lottery = lotteries.firstWhere((element) => element.lid == value);
      refreshMultiply(channelsInfo[lottery.lid]!);
      if (value != null && _checkLotteryTime(lottery)) {
        setState(() {
          selectedLottery = lottery;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PlayBoardPaperWidget(
          name: selectedLottery?.lnm??'',
          controller: controller,
          groupList: groupList,
          total: total,
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      widget.onDataChanged();
                    },
                    style: FilledButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: Icon(color: appColor, CustomIcons.home),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTapDown: (TapDownDetails details) {
                        _showPopupMenu(details.globalPosition);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            selectedLottery != null
                                ? selectedLottery!.lnm
                                : 'រាត្រីសួស្ដី',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w500,
                              color: appColor,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            CustomIcons.down_circle,
                            size: 18,
                            color: appColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      /*Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => BluetoothPage()));*/
                      saveAndPrint();
                    },
                    style: FilledButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: Icon(color: appColor, CustomIcons.printer),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 3,
                  right: 3,
                  top: 0,
                  bottom: 0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFFFFAB00),
                            style: BorderStyle.solid,
                            width: 1.0,
                          ),
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(5),
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 20,
                                ),
                                scrollDirection: Axis.vertical,
                                itemCount: groupList.length,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final item = groupList[index];
                                  return PlayBoardWidget(model: item);
                                },
                              ),
                            ),
                            Divider(color: Color(0xFFFFAB00), height: 1),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: Row(
                                spacing: 10,
                                children: [
                                  Text('សរុប:', style: TextStyle(fontSize: 20)),
                                  Text(
                                    total.toStringAsFixed(0),
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 2),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Expanded(
                                      child: TextButton(
                                        onPressed: () {
                                          showModalBottomSheet<void>(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return Container(
                                                height: MediaQuery.of(
                                                  context,
                                                ).size.height,
                                                color: Colors.white,
                                                child: Center(
                                                  child: GridView.count(
                                                    primary: false,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 20,
                                                          horizontal: 10,
                                                        ),
                                                    childAspectRatio: (3 / 1),
                                                    crossAxisSpacing: 10,
                                                    mainAxisSpacing: 10,
                                                    crossAxisCount: 3,
                                                    children:
                                                        channelsInfo[selectedLottery!
                                                                .lid]!
                                                            .map((obj) {
                                                              var w = ChannelWidget(
                                                                model: obj,
                                                                onPressed: () {
                                                                  setState(() {
                                                                    selectedChannel =
                                                                        obj;
                                                                  });
                                                                  Navigator.pop(
                                                                    context,
                                                                  );
                                                                },
                                                              );
                                                              return w;
                                                            })
                                                            .toList(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ), // <-- Radius
                                          ),
                                          backgroundColor: buttonColor,
                                        ),
                                        child: Text(
                                          selectedChannel != null
                                              ? selectedChannel!.cnm
                                              : '',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    TextButton(
                                      onPressed: () {},
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ), // <-- Radius
                                        ),
                                        elevation: 0,
                                        backgroundColor: Color(0xFFFFAB00),
                                      ),
                                      child: Text(
                                        'រៀល',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    TextFieldWidget(
                                      controller: controllerNum1,
                                      focusNode: _focusNum1,
                                    ),
                                    SizedBox(width: 2),
                                    TextFieldWidget(
                                      controller: controllerAmt,
                                      focusNode: _focusAmt1,
                                    ),
                                  ],
                                ),
                                Visibility(
                                  visible: isIterate,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Icon(
                                            color: Colors.black,
                                            CustomIcons.fa_long_arrow_down_thin,
                                          ),
                                        ),
                                      ),
                                      Expanded(child: Text('')),
                                    ],
                                  ),
                                ),
                                Visibility(
                                  visible: isIterate,
                                  child: Row(
                                    children: [
                                      TextFieldWidget(
                                        controller: controllerNum2,
                                        focusNode: _focusNum2,
                                      ),
                                      SizedBox(width: 2),
                                      TextFieldWidget(
                                        controller: controllerAmt,
                                        focusNode: _focusAmt2,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          StaggeredGrid.count(
                            axisDirection: AxisDirection.down,
                            crossAxisCount: 3,
                            mainAxisSpacing: 2,
                            crossAxisSpacing: 2,
                            children: [
                              const StaggeredGridTile.count(
                                crossAxisCellCount: 1,
                                mainAxisCellCount: 1,
                                child: TextButtonWidget(text: '<<<'),
                              ),
                              StaggeredGridTile.count(
                                crossAxisCellCount: 1,
                                mainAxisCellCount: 1,
                                child: IconButtonWidget(
                                  icon: CustomIcons.fa_long_arrow_left,
                                  onPressed: () {},
                                ),
                              ),
                              StaggeredGridTile.count(
                                crossAxisCellCount: 1,
                                mainAxisCellCount: 1,
                                child: IconButtonWidget(
                                  icon: CustomIcons.fa_long_arrow_right,
                                  onPressed: () {},
                                ),
                              ),
                              StaggeredGridTile.count(
                                crossAxisCellCount: 1,
                                mainAxisCellCount: 1,
                                child: IconButtonWidget(
                                  icon: CustomIcons.fa_long_arrow_up,
                                  onPressed: () {},
                                ),
                              ),
                              StaggeredGridTile.count(
                                crossAxisCellCount: 1,
                                mainAxisCellCount: 1,
                                child: IconButtonWidget(
                                  icon: CustomIcons.fa_long_arrow_down,
                                  onPressed: () {
                                    iterate();
                                  },
                                ),
                              ),
                              const StaggeredGridTile.count(
                                crossAxisCellCount: 1,
                                mainAxisCellCount: 1,
                                child: TextButtonWidget(text: '>'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(3),
              child: StaggeredGrid.count(
                axisDirection: AxisDirection.down,
                crossAxisCount: 5,
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
                children: [
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: IconButtonWidget(
                      icon: CustomIcons.backspace_fill_up,
                      onPressed: () {},
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '7',
                      onPressed: () {
                        insertNum('7');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '8',
                      onPressed: () {
                        insertNum('8');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '9',
                      onPressed: () {
                        insertNum('9');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: IconButtonWidget(
                      icon: CustomIcons.x_lg,
                      onPressed: () {
                        permutations1();
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: IconButtonWidget(
                      icon: CustomIcons.backspace_fill,
                      onPressed: () {},
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '4',
                      onPressed: () {
                        insertNum('4');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '5',
                      onPressed: () {
                        insertNum('5');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '6',
                      onPressed: () {
                        insertNum('6');
                      },
                    ),
                  ),
                  const StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1.5,
                    child: TextButtonWidget(text: '+'),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: IconButtonWidget(
                      icon: CustomIcons.backspace,
                      onPressed: () {
                        deleteText();
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '1',
                      onPressed: () {
                        insertNum('1');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '2',
                      onPressed: () {
                        insertNum('2');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '3',
                      onPressed: () {
                        insertNum('3');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1.5,
                    child: IconButtonWidget(
                      icon: CustomIcons.ic_return,
                      onPressed: () {
                        enterPressed();
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: 'វគ្គថ្មី',
                      onPressed: () {
                        newPlayBoard();
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 2,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '0',
                      onPressed: () {
                        insertNum('0');
                      },
                    ),
                  ),
                  const StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(text: '.'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;

  void insertNum(String number) {
    setState(() {
      if (_focusNum1.hasFocus) {
        if (controllerNum1.text.contains('x')) {
          return;
        }
        final updatedText = controllerNum1.text + number;
        if (updatedText.length - 1 == 4) {
          return;
        }
        controllerNum1.value = TextEditingValue(
          text: updatedText,
          selection: TextSelection.fromPosition(
            TextPosition(offset: updatedText.length),
          ),
        );
      } else if (_focusAmt1.hasFocus || _focusAmt2.hasFocus) {
        if (controllerAmt.text.isEmpty && number == "0") {
          return;
        }
        final updatedText = controllerAmt.text + number;
        if (updatedText.length - 1 == 5) {
          return;
        }
        controllerAmt.value = TextEditingValue(
          text: updatedText,
          selection: TextSelection.fromPosition(
            TextPosition(offset: updatedText.length),
          ),
        );
      } else if (_focusNum2.hasFocus) {
        final updatedText = controllerNum2.text + number;
        if (updatedText.length - 1 == 4) {
          return;
        }
        controllerNum2.value = TextEditingValue(
          text: updatedText,
          selection: TextSelection.fromPosition(
            TextPosition(offset: updatedText.length),
          ),
        );
      }
    });
  }

  void _removeText(TextEditingController controller) {
    final text = controller.text;
    if (text.isEmpty) {
      return;
    }
    final updatedText = text.substring(0, text.length - 1);
    controller.value = TextEditingValue(
      text: updatedText,
      selection: TextSelection.collapsed(offset: updatedText.length),
    );
  }

  void deleteText() {
    if (_focusAmt1.hasFocus && controllerAmt.text.isEmpty) {
      _focusNum1.requestFocus();
    } else if (_focusAmt2.hasFocus && controllerAmt.text.isEmpty) {
      _focusNum2.requestFocus();
    } else if (_focusNum2.hasFocus && controllerNum2.text.isEmpty) {
      _focusAmt1.requestFocus();
    } else if (_focusNum1.hasFocus) {
      _removeText(controllerNum1);
    } else if (_focusAmt1.hasFocus || _focusAmt2.hasFocus) {
      _removeText(controllerAmt);
    } else if (_focusNum2.hasFocus) {
      _removeText(controllerNum2);
    }
  }

  void enterPressed() {
    if (_focusNum1.hasFocus) {
      _focusAmt1.requestFocus();
      return;
    } else {
      if (isIterate) {
        if (_focusAmt1.hasFocus) {
          _focusNum2.requestFocus();
        } else if (_focusNum2.hasFocus) {
          _focusAmt2.requestFocus();
        }
      }
    }

    final num1 = controllerNum1.text;
    final num2 = controllerNum2.text;
    final amount = controllerAmt.text;
    if (!isIterate) {
      if (num1.length >= 2 && amount.isNotEmpty) {
        insertToBoard();
      }
    } else {
      if (num2.length == num1.length) {
        if (num1 == num2 || int.parse(num1) > int.parse(num2)) {
          toast('មិនត្រឹមត្រូវ');
        } else if (_focusAmt2.hasFocus && amount.isNotEmpty) {
          insertToBoard();
        }
      } else {
        toast('មិនត្រឹមត្រូវ');
      }
    }
  }

  void insertToBoard() {
    final num1 = controllerNum1.text;
    final num2 = controllerNum2.text;
    final price = controllerAmt.text;
    int quantity = 1;
    String detail = num1;
    if (num1.containsIgnoreCase('x')) {
      final listNumber = replaceDuplicate(
        permutations(num1.replaceAll('x', '').split('')),
      );
      detail = listNumber.join(',');
      quantity = listNumber.length;
    } else if (num2.isNotEmpty) {
      final n1 = int.parse(num1);
      final n2 = int.parse(num2);
      if (num1.length == 2) {
        int stepNo = 0;
        if (isRepeatNumber(num1) && isRepeatNumber(num2)) {
          stepNo = 11;
        } else if (num1[0] == num2[0]) {
          stepNo = 1;
        } else if (num1[1] == num2[1]) {
          stepNo = 10;
        } else {
          toast('មិនត្រឹមត្រូវ');
          return;
        }
        List<int> range = [];
        for (int i = n1; i <= n2; i += stepNo) {
          range.add(i);
        }
        quantity = range.length;
        detail = range.first.toString().padLeft(2, '0');
        // Format subsequent numbers with a preceding comma
        for (int i = 1; i < range.length; i++) {
          detail += ",${range[i].toString().padLeft(2, '0')}";
        }
      } else {
        int stepNo = 0;
        if (isRepeatNumber(num1) && isRepeatNumber(num2)) {
          stepNo = 111;
        } else if (num1[0] == num2[0] && num1[1] == num2[1]) {
          stepNo = 1;
        } else if (num1[0] == num2[0] && num1[2] == num2[2]) {
          stepNo = 10;
        } else if (num1[1] == num2[1] && num1[2] == num2[2]) {
          stepNo = 100;
        } else {
          toast('មិនត្រឹមត្រូវ');
          return;
        }
        List<int> range = [];
        for (int i = n1; i <= n2; i += stepNo) {
          range.add(i);
        }

        quantity = range.length;
        for (int i = 1; i < range.length; i++) {
          detail += (i == 0)
              ? range[i].toString().padLeft(3, '0')
              : ",${range[i].toString().padLeft(3, '0')}";
        }
      }
    }

    if (selectedChannel != null) {
      final playModel = PlayModel(
        cpid: selectedChannel!.cpid,
        num1: num1,
        num2: num2,
        price: double.parse(price),
        quantity: quantity,
        detail: detail,
        ord: 1,
        cnm: selectedChannel!.cnm,
      );
      preparePlaylistNum(playModel);
      _total(playModel);
    }
    newNumber();
  }

  List<PlayTypeItem> groupList = [];
  final linkedHashMap = <String, List<PlayModel>>{};
  void preparePlaylistNum(PlayModel playModel) {
    groupList.clear();
    final cnm = playModel.cnm;
    if (cnm != null) {
      if (!linkedHashMap.containsKey(cnm)) {
        linkedHashMap[cnm] = [];
      }
      linkedHashMap[cnm]?.add(playModel);
      for (String name in linkedHashMap.keys) {
        groupList.add(PlayTypeItem(type: 1, name: name, model: null));
        for (PlayModel o in linkedHashMap[name]!) {
          groupList.add(PlayTypeItem(type: 2, name: null, model: o));
        }
      }
      setState(() {
        groupList;
      });
    }
  }

  final multiply2Digit = HashMap<int, int>();
  final multiply3Digit = HashMap<int, int>();
  final multiply4Digit = HashMap<int, int>();
  double total = 0.0;
  void _total(PlayModel playModel) {
    final num1 = playModel.num1.replaceAll('x', '');
    final cpid = playModel.cpid;
    final price = playModel.price;
    final quantity = playModel.quantity;
    int? multiply = 1;
    if (num1.length == 2) {
      multiply = multiply2Digit[cpid];
    } else if (num1.length == 3) {
      multiply = multiply3Digit[cpid];
    } else if (num1.length == 4) {
      multiply = multiply4Digit[cpid];
    } else {
      multiply = 1;
    }

    setState(() {
      total += price * quantity * (multiply ?? 1);
    });

    /*

    // For printing total
    binding.printLayout.tvTotal.text = getString(R.string.total2, "$total")*/
  }

  void newNumber() {
    setState(() {
      controllerNum1.text = '';
      controllerNum2.text = '';
      controllerAmt.text = '';
      isIterate = false;
      _focusNum1.requestFocus();
    });
  }

  void iterate() {
    final text = controllerNum1.text;
    if (text.contains('x') || text.length < 2) {
      return;
    }
    setState(() {
      isIterate = !isIterate;
    });
    if (isIterate) {
      _focusNum2.requestFocus();
    } else {
      _focusNum1.requestFocus();
    }
  }

  void permutations1() {
    if (isIterate) {
      return;
    }
    final text = controllerNum1.text;
    if (_focusNum1.hasFocus &&
        text.length >= 2 &&
        text.length <= 3 &&
        !text.contains("x") // If not contain x
        &&
        !isRepeatNumber(text)) {
      // If not the same number
      insertNum("x");
      _focusAmt1.requestFocus();
    }
  }

  void newPlayBoard() {
    setState(() {
      groupList.clear();
      controllerNum1.text = '';
      controllerNum2.text = '';
      controllerAmt.text = '';
      isIterate = false;
      linkedHashMap.clear();
      total = 0.0;
      _focusNum1.requestFocus();
    });
  }

  bool isRepeatNumber(String text) {
    if (text.isEmpty) {
      return true;
    }
    // ^ asserts position at start of the string
    // $ asserts position at the end of the string
    final regex = RegExp(r'^(.)\1*$');
    return regex.hasMatch(text);
  }

  bool _checkLotteryTime(LotteryModel lottery) {
    final now = DateTime.now();
    final todayHour = now.hour;
    final todayMinute = now.minute;
    final enable =
        todayHour < lottery.closedH ||
        (todayHour == lottery.closedH && todayMinute <= lottery.closedM);
    return enable;
  }

  void _print() async {
    final bytes = await controller.capture();
    if (bytes == null) {
      return;
    }
    final cmd = await CommandTool.escImageCmd(bytes);
    await BluetoothPrintPlus.write(cmd);
  }
}
