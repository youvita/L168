import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/notifiers.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../widgets/month_widget.dart';
import '../widgets/year_chooser_widget.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> with AutomaticKeepAliveClientMixin {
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
    selectedDate = DateTime(today.year, today.month, 1);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(
          index: selectedDate.month - 1);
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
            Expanded(child: Center(child: YearChooserWidget(pageNotifier: reportPageNotifier))),
          ],
        ),
        SizedBox(
          height: 70,
          child: ValueListenableBuilder(
            valueListenable: reportPageNotifier,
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
                      padding: const EdgeInsets.all(5.0),
                      child: MonthWidget(
                        monthText: DateFormat('MMMM', 'km_KH').format(date),
                        isThisMonth: selectedDate == date,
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
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;


  List<DateTime> _generateDates(DateTime date) {
    List<DateTime> dates = [];
    // Fill current month's dates
    for (int month = 1; month <= 12; month++) {
      dates.add(DateTime(date.year, month, 1));
    }
    return dates;
  }

  void getPlaylist(String date) {
    //restClient.getPlaylist(1, 20, date);
  }

}
