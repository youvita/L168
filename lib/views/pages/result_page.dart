import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/result_res_model.dart';
import 'package:l168/data/notifiers.dart';
import 'package:l168/views/widgets/day_widget.dart';
import 'package:l168/views/widgets/result_normal_widget.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../data/model/result_model.dart';
import '../widgets/date_chooser_widget.dart';
import 'package:intl/intl.dart';

import '../widgets/result_multi_input_widget.dart';
import '../widgets/result_normal_input_widget.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage>
    with AutomaticKeepAliveClientMixin {
  late DateTime today;
  late List<DateTime> dates;
  late List<ResultResModel> results;
  late DateTime selectedDate;
  final _scrollController = ItemScrollController();
  bool isAdmin = false;

  final _colorList = [
    Color(0xFFF97316),
    Color(0xFFEC4899),
    Color(0xFF22C55E),
    Color(0xFF3B82F6),
  ];

  @override
  void initState() {
    today = DateTime.now();
    dates = _generateDates(today);
    results = [];
    selectedDate = DateUtils.dateOnly(today);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(index: selectedDate.day - 1);
    });
    getResult(DateFormat('yyyy-MM-dd').format(DateTime.now()));
    storage.getProfile().then((value) {
      setState(() {
        isAdmin = value?.role == 2;
      });
    },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: DateChooserWidget(pageNotifier: resultPageNotifier),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 70,
          child: ValueListenableBuilder(
            valueListenable: resultPageNotifier,
            builder: (context, value, child) {
              dates = _generateDates(value);
              return ScrollablePositionedList.builder(
                itemScrollController: _scrollController,
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final date = dates[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDate = date;
                      });
                      getResult(DateFormat('yyyy-MM-dd').format(date));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 2.5,
                        right: 2.5,
                        top: 5,
                        bottom: 5,
                      ),
                      child: DayWidget(
                        dayText: DateFormat('EEE', 'km_KH').format(date),
                        dayNum: date.day.toString(),
                        isToday: selectedDate == date,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: results.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final data = results[index];
              return Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    width: double.infinity,
                    child: Text(
                      data.lnm,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: getResultWidget(data.lnm, data.result),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget getResultWidget(String lotteryName, List<ResultModel> results) {
    bool isMulti = results.any((element) => element.multi);
    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      childAspectRatio: 1/0.6,
      crossAxisCount: 2,
      shrinkWrap: true,
      children:  getStaggeredGridTile(lotteryName, results, isMulti),
    );
    return StaggeredGrid.count(
      crossAxisCount: 4,
      mainAxisSpacing: 5,
      crossAxisSpacing: 5,
      children: getStaggeredGridTile(lotteryName, results, isMulti),
    );
  }

  @override
  bool get wantKeepAlive => true;

  List<Widget> getStaggeredGridTile(String lotteryName, List<ResultModel> results, bool isMulti) {
    List<Widget> tiles = [];
    for (var obj in results) {
      tiles.add(
        GestureDetector(
          onTap: () {
            if (isAdmin) {
              obj.multi?_showMultiInput(lotteryName, obj):_showNormalInput(lotteryName, obj);
            }
          },
          child: ResultNormalWidget(
            name: obj.cnm,
            digit2: obj.digit2,
            digit3: obj.digit3,
            color: _colorList[obj.cid - 1 % 4],
            isMulti: obj.multi,
          ),
        ),
      );
    }
    return tiles;
  }

  List<DateTime> _generateDates(DateTime month) {
    int numDays = DateTime(month.year, month.month + 1, 0).day;
    List<DateTime> dates = [];
    // Fill current month's dates
    for (int day = 1; day <= numDays; day++) {
      dates.add(DateTime(month.year, month.month, day));
    }
    return dates;
  }

  void getResult(String date) {
    restClient.getResult(date).then((value) {
      setState(() {
        results = value.data ?? [];
      });
    });
  }

  void _showNormalInput(String lotteryName, ResultModel obj) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Wrap(
          children: [Container(
            color: Colors.white,
            child: Center(
              child: ResultNormalInputWidget(name: lotteryName, model: obj, callback: (p0) {
                obj = p0;
                setState(() {
                  results;
                });
              },),
            ),
          )],
        );
      },
    );
  }

  void _showMultiInput(String lotteryName, ResultModel obj) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Wrap(
          children: [Container(
            color: Colors.white,
            child: Center(
              child: ResultMultiInputWidget(name: lotteryName, model: obj, callback: (p0) {
                obj = p0;
                setState(() {
                  results;
                });
              },),
            ),
          )],
        );
      },
    );
  }
}
