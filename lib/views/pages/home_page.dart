import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/agency_model.dart';
import 'package:l168/data/model/home.dart';
import 'package:l168/data/notifiers.dart';
import 'package:l168/views/pages/user/login_page.dart';
import 'package:l168/views/widgets/day_widget.dart';
import 'package:l168/views/widgets/empty_widget.dart';
import 'package:l168/views/widgets/home_widget.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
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
  final agencyItems = List<PopupMenuItem<AgencyModel>>.empty(growable: true);
  // Generate a list of dummy items
  AgencyModel? selectedAgency;
  final _scrollLoadMore = ScrollController();
  int _currentPage = 1;
  bool isLastPage = false;

  @override
  void initState() {
    today = DateTime.now();
    dates = _generateDates(today);
    selectedDate = DateUtils.dateOnly(today);
    _scrollLoadMore.addListener(_loadMore);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(index: selectedDate.day - 1);
      getAgencies();
      storage.getProfile().then((o) {
        if (o != null) {
          AgencyModel model = AgencyModel(
            o.uid,
            o.name,
            o.phone,
            '',
            o.status,
            '',
          );
          final item = PopupMenuItem(
            value: model,
            child: Center(
              child: Text(model.name, style: TextStyle(color: Colors.black87)),
            ),
          );
          setState(() {
            agencyItems.add(item);
            selectedAgency = model;
          });
          getPlaylist(today);
        }
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollLoadMore.dispose();
    super.dispose();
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
                  _showStandardLogoutDialog(context);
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
            /*Padding(
              padding: const EdgeInsets.only(right: 10),
              child: DropdownButton(
                iconSize: 0,
                value: selectedAgency,
                items: agencyItems
                    .map(
                      (e) => DropdownMenuItem<AgencyModel>(
                        value: e.value,
                        child: Text('${e.value?.name}'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedAgency = value;
                  });
                  _reload();
                },
              ),
            ),*/
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: GestureDetector(
                onTapDown: (TapDownDetails details) {
                  _showPopupMenu(details.globalPosition);
                },
                child: Row(
                  children: [
                    Text(selectedAgency?.name??'Error'),
                    Icon(Icons.arrow_drop_down_sharp)
                  ],
                ),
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
                      _reload();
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
            child: Consumer<HomeNotifier>(
              builder:
                  (BuildContext context, HomeNotifier value, Widget? child) =>
                      Stack(
                        children: [
                          Visibility(
                            visible: value.items.isEmpty,
                            child: EmptyWidget(),
                          ),
                          MasonryGridView.count(
                            scrollDirection: Axis.vertical,
                            controller: _scrollLoadMore,
                            itemCount: value.items.length,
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
                              return HomeWidget(model: value.items[index]);
                            },
                          ),
                        ],
                      ),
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

  void getAgencies() {
    restClient.getAgencies().then((value) {
      for (AgencyModel o in value.data ?? []) {
        final item = PopupMenuItem(
          value: o,
          child: Center(
            child: Text(o.name, style: TextStyle(color: Colors.black87)),
          ),
        );
        agencyItems.add(item);
      }
      setState(() {
        agencyItems;
      });
    });
  }

  void _reload() {
    _currentPage = 1;
    Provider.of<HomeNotifier>(context, listen: false).removeAll();
    getPlaylist(selectedDate);
  }

  Future<void> _refresh() async {
    _reload();
  }

  void getPlaylist(DateTime date) {
    _getPlaylist(DateFormat('yyyy-MM-dd').format(date));
  }

  void _getPlaylist(String date) {
    restClient.getPlaylist(_currentPage, 20, date, selectedAgency?.uid).then((
      value,
    ) {
      isLastPage = (value.data?.length ?? 0) < 20;
      Provider.of<HomeNotifier>(context, listen: false).adds(value.data ?? []);
    });
  }

  void _loadMore() {
    if (!isLastPage &&
        _scrollLoadMore.position.pixels ==
            _scrollLoadMore.position.maxScrollExtent) {
      _currentPage++;
      getPlaylist(selectedDate);
    }
  }

  List<PlayTypeItem> preparePlaylistNum(List<PlayModel> list) {
    List<PlayTypeItem> groupList = [];
    final linkedHashMap = <String, List<PlayModel>>{};
    for (PlayModel o in list) {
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

  void _showPopupMenu(Offset offset) async {
    double left = offset.dx;
    double top = offset.dy;
    await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(left * 0.8, top * 1.5, left, 0),
      items: agencyItems,
      elevation: 8.0,
    ).then((value) {
      if (value != null) {
        setState(() {
          selectedAgency = value;
        });
        _reload();
      }
    });
  }

  void _showStandardLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('ចាកចេញ'),
          content: Text('តើអ្នកពិតជាចង់ចាកចេញពី L168 នេះមែនទេ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('បោះបង់'),
            ),
            TextButton(
              onPressed: () {
                storage.clearData();
                //Navigator.of(context).pop();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                  (route) => false,
                );
                //_handleLogout(context);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text('ចាកចេញ'),
            ),
          ],
        );
      },
    );
  }
}
