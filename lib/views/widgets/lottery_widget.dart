import 'package:flutter/material.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/views/widgets/lottery_name_widget.dart';

import '../../data/model/lottery_model.dart';
import 'buttons/close_button_widget.dart';

class LotteryWidget extends StatefulWidget {
  const LotteryWidget({super.key});

  @override
  State<LotteryWidget> createState() => _LotteryWidgetState();
}

class _LotteryWidgetState extends State<LotteryWidget> {
  final List<LotteryModel> lotteries = [];

  @override
  void initState() {
    _getLotteries();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 0),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Stack(
              children: [
                CloseButtonWidget(),
                Center(
                  child: const Text(
                    'ម៉ោងបិទ',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Flexible(
                fit: FlexFit.tight,
                flex: 1,
                child: Center(
                  child: Text(
                    'ល.រ',
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
              ),
              Flexible(
                fit: FlexFit.tight,
                flex: 2,
                child: Center(
                  child: Text(
                    'ឆ្នោត',
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
              ),
              Flexible(
                fit: FlexFit.tight,
                flex: 2,
                child: Center(
                  child: Text(
                    'ម៉ោងបិទ',
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
              itemCount: lotteries.length,
              itemBuilder: (context, index) {
                final o = lotteries[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        flex: 1,
                        child: Center(
                          child: Text('${o.lid}', style: _textStyle()),
                        ),
                      ),
                      Flexible(
                        fit: FlexFit.tight,
                        flex: 2,
                        child: GestureDetector(
                          onTap: () {
                            storage.getProfile().then((obj) {
                              if(obj?.role == 2) {
                                _showInputName(o);
                              }
                            },);

                          },
                          child: Center(
                            child: Text(o.lnm, style: _textStyle()),
                          ),
                        ),
                      ),
                      Flexible(
                        fit: FlexFit.tight,
                        flex: 2,
                        child: GestureDetector(
                          onTap: () {
                            storage.getProfile().then((obj) {
                              if(obj?.role == 2) {
                                _showTimePicker(o);
                              }
                            },);
                          },
                          child: Center(
                            child: Text(
                              _timeStart(o),
                              style: _textStyle(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void close() {
    Navigator.pop(context);
  }

  void _getLotteries() {
    restClient.getLotteries().then((res) {
      if (res.data != null) {
        setState(() {
          lotteries.addAll(res.data!);
        });
      }
    });
  }

  TextStyle _textStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    );
  }

  String _timeStart(LotteryModel model) {
    int hour = model.closedH;
    int minute = model.closedM;
    int mHour = hour;
    String time = '';
    if (hour < 12) {
      time = "ព្រឹក";
    } else if (hour == 12) {
      time = "ថ្ងៃ";
    } else {
      mHour -= 12;
      if (hour < 18) {
        time = "ល្ងាច";
      } else {
        time = "យប់";
      }
    }
    return "${mHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $time";
  }

  void _showInputName(LotteryModel model) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: LotteryNameWidget(model: model, callback: (p0) {

          },),
        );
      },
    );
  }

  void _showTimePicker(LotteryModel model) {
    Future<TimeOfDay?> selectedTime24Hour = showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: model.closedH, minute: model.closedM),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    selectedTime24Hour.then((value) {
      if (value != null) {
        model.closedH = value.hour;
        model.closedM = value.minute;
        restClient.updateLottery(model).then((value) {
          setState(() {
            model;
          });
        },);
      }

    },);
  }

}
