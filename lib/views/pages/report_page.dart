import 'package:flutter/material.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/report_model.dart';
import 'package:l168/data/notifiers.dart';
import 'package:intl/intl.dart';
import 'package:l168/views/widgets/report_agency_widget.dart';
import 'package:l168/views/widgets/total_widget.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../widgets/date_chooser_widget.dart';
import '../widgets/day_widget.dart';
import '../widgets/empty_widget.dart';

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
  ReportModel? model;

  @override
  void initState() {
    today = DateTime.now();
    dates = _generateDates(today);
    //selectedDate = DateTime(today.year, today.month, 1);
    selectedDate = DateUtils.dateOnly(today);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      //_scrollController.jumpTo(index: selectedDate.month - 1);
      _scrollController.jumpTo(index: selectedDate.day - 1);
    });
    _getReports(today);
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
            Expanded(child: Center(child: DateChooserWidget(pageNotifier: reportPageNotifier))),
            //Expanded(child: Center(child: YearChooserWidget(pageNotifier: reportPageNotifier))),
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
                      _getReports(date);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      /*child: MonthWidget(
                        monthText: DateFormat('MMMM', 'km_KH').format(date),
                        isThisMonth: selectedDate == date,
                      ),*/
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
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(child: TotalWidget(text: 'ផ្ទាល់ខ្លួន', total: model?.myTotal??0, amount: model?.myAmount??0)),
              SizedBox(width: 10,),
              Expanded(child: TotalWidget(text: 'ភ្នាក់ងារ', total: model?.agencyTotal??0, amount: model?.agencyAmount??0)),
            ],
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              Visibility(visible: model?.agencies.isEmpty == true, child: EmptyWidget()),
              ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: model?.agencies.length??0,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final obj = model?.agencies[index];
                  return ReportAgencyWidget(model: obj);
                },
              ),
            ],
          )
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;


  /*List<DateTime> _generateDates(DateTime date) {
    List<DateTime> dates = [];
    // Fill current month's dates
    for (int month = 1; month <= 12; month++) {
      dates.add(DateTime(date.year, month, 1));
    }
    return dates;
  }*/

  List<DateTime> _generateDates(DateTime month) {
    int numDays = DateTime(month.year, month.month + 1, 0).day;
    List<DateTime> dates = [];
    // Fill current month's dates
    for (int day = 1; day <= numDays; day++) {
      dates.add(DateTime(month.year, month.month, day));
    }
    return dates;
  }

  void _getReports(DateTime date) {
    restClient.getReport(date.year, date.month, date.day).then((value) {
      setState(() {
        model = value.data;
      });
    },);
  }

}
