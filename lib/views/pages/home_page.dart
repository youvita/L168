import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/notifiers.dart';
import 'package:l168/views/widgets/day_widget.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../widgets/date_chooser_widget.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with AutomaticKeepAliveClientMixin {
  late DateTime today;
  late List<DateTime> dates;
  late DateTime selectedDate;
  final _scrollController = ItemScrollController();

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
    today = DateTime.now();
    dates = _generateDates(today);
    selectedDate = DateUtils.dateOnly(today);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(
          index: selectedDate.day - 1);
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
                onTap: () {},
                child: Image(
                  image: AssetImage('assets/images/profile.png'),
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
                child: Image(
                  image: AssetImage('assets/images/exit.png'),
                  fit: BoxFit.cover,
                  height: 30,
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
          child: Stack(
            children: [
              MasonryGridView.count(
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
                  return Card(
                    // Give each item a random background color
                    color: Color.fromARGB(
                      Random().nextInt(256),
                      Random().nextInt(256),
                      Random().nextInt(256),
                      Random().nextInt(256),
                    ),
                    key: ValueKey(_items[index]['id']),
                    child: SizedBox(
                      height: _items[index]['height'],
                      child: Center(
                        child: Text(
                          _items[index]['title'],
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 70,
                      width: 70,
                      child: Image.asset('assets/images/button_normal.png'),
                    ),
                    Icon(Icons.add, color: Colors.white, size: 30),
                  ],
                ),
              ),
            ],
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
    restClient.getPlaylist(1, 20, date);
  }

  @override
  bool get wantKeepAlive => true;

}
