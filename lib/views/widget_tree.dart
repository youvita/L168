import 'package:flutter/material.dart';
import 'package:l168/data/notifiers.dart';
import 'package:l168/views/pages/home_page.dart';
import 'package:l168/views/pages/report_page.dart';
import 'package:l168/views/pages/result_page.dart';
import 'package:l168/views/pages/setting_page.dart';
import 'package:l168/views/widgets/my_navbar_widget.dart';


List<Widget> pages = [const HomePage(), const ResultPage(), const ReportPage(), SettingPage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*appBar: PreferredSize(
        preferredSize: Size.fromHeight(200), // Set this height
        child: Container(
          height: 200,
          color: Colors.teal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Icon(CustomIcons.columns_gap), Text('Two'), Text('Three'), Text('Four')],
          ),
        ),
      ),*/
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: selectedPageNotifier,
          builder: (context, value, child) {
            return pages.elementAt(value);
          },
        ),
      ),
      bottomNavigationBar: MyNavbarWidget(),
    );
  }
}
