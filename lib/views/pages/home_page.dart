import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/home_model.dart';
import 'package:l168/data/notifiers.dart';
import 'package:l168/views/widgets/day_widget.dart';
import 'package:l168/views/widgets/home_widget.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../data/item/home_item.dart';
import '../../data/item/play_type_item.dart';
import '../../data/model/play_model.dart';
import '../widgets/date_chooser_widget.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  late DateTime today;
  late List<DateTime> dates;
  late DateTime selectedDate;
  final _scrollController = ItemScrollController();

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(seconds: 3));

    /// When all needed is done change state.
    //_controller.sink.add(SwipeRefreshState.hidden);
  }

  // Generate a list of dummy items
  final List<HomeItem> _items = [];

  @override
  void initState() {
    today = DateTime.now();
    dates = _generateDates(today);
    selectedDate = DateUtils.dateOnly(today);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(index: selectedDate.day - 1);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: GestureDetector(
                onTap: () {
                  storage.clearData();
                },
                child: Image(
                  image: AssetImage('assets/images/exit.png'),
                  fit: BoxFit.cover,
                  height: 30,
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: DateChooserWidget(pageNotifier: homePageNotifier),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: GestureDetector(
                onTap: () {},
                child: Text('data'),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 70,
          child: ValueListenableBuilder(
            valueListenable: homePageNotifier,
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
                      getPlaylist(DateFormat('yyyy-MM-dd').format(date));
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
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: MasonryGridView.count(scrollDirection: Axis.vertical,
            
              itemCount: _items.length,
              padding: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 5,
              ),
              // the number of columns
              crossAxisCount: 3,
              // vertical gap between two items
              mainAxisSpacing: 4,
              // horizontal gap between two items
              crossAxisSpacing: 4,
              itemBuilder: (context, index) {
                // display each item with a card
                return HomeWidget(model: _items[index]);
              },
            ),
          ),
        ),
      ],
    );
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

  void getPlaylist(String date) {
    restClient.getPlaylist(1, 20, date).then((value) {
      for(HomeModel o in value.data??[]) {
        _items.add(HomeItem(lnm: o.lnm, total: o.total.toStringAsFixed(0), pid: o.pid, created: DateFormat('hh:mm a').format(o.created), repay: o.repay, data: preparePlaylistNum(o.data)));
      }
      setState(() {
        _items;
      });
    },);
  }


  List<PlayTypeItem> preparePlaylistNum(List<PlayModel> list) {
    List<PlayTypeItem> groupList = [];
    final linkedHashMap = <String, List<PlayModel>>{};
    for(PlayModel o in list) {
      final cnm = o.cnm;
      if (!linkedHashMap.containsKey(cnm)) {
        linkedHashMap[cnm!] = [];
      }
      linkedHashMap[cnm]?.add(o);
    }

    for (String name in linkedHashMap.keys) {
      groupList.add(PlayTypeItem(type: 1, name: name, model: null));
      for (PlayModel o in linkedHashMap[name]!) {
        groupList.add(PlayTypeItem(type: 2, name: null, model: o));
      }
    }
    return groupList;
  }

  @override
  bool get wantKeepAlive => true;
}
