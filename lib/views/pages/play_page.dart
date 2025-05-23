import 'dart:collection';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/core/colors_util.dart';
import 'package:l168/data/core/string_util.dart';
import 'package:l168/data/core/toast_util.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/channel_model.dart';
import 'package:l168/data/model/lottery_model.dart';
import 'package:l168/views/widget_tree.dart';
import 'package:l168/views/widgets/channel_widget.dart';
import 'package:l168/views/widgets/icon_button_widget.dart';
import 'package:l168/views/widgets/text_button_widget.dart';
import '../../custom_icons_icons.dart';
import '../../data/model/play_model.dart';
import '../widgets/text_field_widget.dart';

class PlayPage extends StatefulWidget {
  final void Function(int) onDataChanged;
  const PlayPage({super.key, required this.onDataChanged});

  @override
  State<PlayPage> createState() => _PlayPageState();
}

class _PlayPageState extends State<PlayPage> {
  final widgetTree = WidgetTree();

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

  // Generate a list of dummy items
  final List<Map<String, dynamic>> _items = List.generate(
    200,
    (index) => {
      "id": index,
      "title": "Item $index",
      "height": Random().nextInt(150) + 50.5,
    },
  );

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
    });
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
      if (value != null && _checkLotteryTime(lottery)) {
        setState(() {
          selectedLottery = lottery;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10, bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  widget.onDataChanged(0);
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
                      Icon(CustomIcons.down_circle, size: 18, color: appColor),
                    ],
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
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
                            scrollDirection: Axis.vertical,
                            itemCount: 12,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  Container(

                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 5,
                                    ),
                                    width: double.infinity,
                                    child: Text(
                                      "date.lnm $index",
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    child: Text('data'),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        Divider(color: Color(0xFFFFAB00), height: 1,),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: Row(
                            spacing: 10,
                            children: [
                              Text('សរុប:', style: TextStyle(fontSize: 20)),
                              Text('2450', style: TextStyle(fontSize: 20)),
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
                                            height:
                                                MediaQuery.of(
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
              const StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: 'វគ្គថ្មី'),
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
    );
  }

  void getPlaylist(String date) {
    restClient.getPlaylist(1, 20, date);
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
        if (!compareNum()) {
          toast('មិនត្រឹមត្រូវ');
        } else if (_focusAmt2.hasFocus && amount.isNotEmpty) {
          insertToBoard();
        }
        ;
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
        int stepNo = (n2 - n1 <= 10) ? 1 : 10;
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
        int stepNo =
            (n2 - n1 <= 10)
                ? 1
                : (num2[1] != num1[1])
                ? 10
                : 100;

        List<int> range = [];
        for (int i = n1; i <= n2; i += stepNo) {
          range.add(i);
        }

        quantity = range.length;
        for (int i = 1; i < range.length; i++) {
          detail +=
              (i == 0)
                  ? range[i].toString().padLeft(3, '0')
                  : ",${range[i].toString().padLeft(3, '0')}";
        }
      }

      if (selectedChannel != null) {
        final playModel = PlayModel(
          cpid: selectedChannel!.cpid,
          num1: num1,
          num2: num2,
          price: double.parse(controllerAmt.text),
          quantity: quantity,
          detail: detail,
          ord: 1,
          cnm: selectedChannel!.cnm,
        );
        preparePlaylistNum(playModel);
        total(playModel);
      }

      newNumber();
    }

    print('Quantity: $quantity');
    print('Detail: $detail');
    for (var element in lotteries) {
      print('Lottery: ${element.lnm}');
    }
  }

  void preparePlaylistNum(PlayModel playModel) {}

  void total(PlayModel playModel) {}

  void newNumber() {
    setState(() {
      controllerNum1.text = '';
      controllerNum2.text = '';
      controllerAmt.text = '';
      isIterate = false;
    });
  }

  bool compareNum() {
    final num1 = controllerNum1.text;
    final num2 = controllerNum2.text;
    if (num1 == num2 || int.parse(num1) > int.parse(num2)) {
      return false;
    }

    if (int.parse(num2) - int.parse(num1) <= 10) {
      return true;
    }
    if (num1.length == 2) {
      if (num1[0] != num2[0]) {
        if (num1[1] != num2[1]) {
          return false;
        }
      } else {
        return true;
      }
    } else {
      //num1.length == 3
      int totalDiff = 0;
      for (int i = 0; i < num1.length; i++) {
        if (num2[i] != num1[i]) {
          totalDiff++;
        }
      }

      return totalDiff == 1;
    }
    return false;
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
        isNotEntirelyRepeatedCharacter(text)) {
      // If not the same number
      insertNum("x");
      _focusAmt1.requestFocus();
    }
  }

  bool isNotEntirelyRepeatedCharacter(String text) {
    if (text.isEmpty) {
      return true;
    }
    // ^ asserts position at start of the string
    // $ asserts position at the end of the string
    final regex = RegExp(r'^(.)\1*$');
    return !regex.hasMatch(text);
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
}
