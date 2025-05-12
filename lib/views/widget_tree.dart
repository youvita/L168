import 'package:flutter/material.dart';
import 'package:l168/views/pages/home_page.dart';
import 'package:l168/views/pages/report_page.dart';
import 'package:l168/views/pages/result_page.dart';
import 'package:l168/views/pages/setting_page.dart';

import '../custom_icons_icons.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {

  final pages = [const HomePage(), const ResultPage(), const ReportPage(), SettingPage()];

  final PageController _controller = PageController();
  int _selectedIndex = 0;

  void onTap(int index) {
    if (_selectedIndex != index) {
      _controller.jumpToPage(index);
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  final bottomNavigationBarItems = const [
    BottomNavigationBarItem(
      icon: Icon(CustomIcons.home),
      label: 'បញ្ជី',
    ),
    BottomNavigationBarItem(
      icon: Icon(CustomIcons.result),
      label: 'លទ្ធផល',
    ),
    BottomNavigationBarItem(
      icon: Icon(CustomIcons.report),
      label: 'របាយការណ៍',
    ),
    BottomNavigationBarItem(
      icon: Icon(CustomIcons.setting),
      label: 'ការកំណត់',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
            controller: _controller,
            onPageChanged: onTap,
            children: pages
        )
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF3D72B4),
        unselectedItemColor: Color(0xFFC1BECF),
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        currentIndex: _selectedIndex,
        onTap: onTap,
        items: bottomNavigationBarItems,
      ),
    );
  }

}
