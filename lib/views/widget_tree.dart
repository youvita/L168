import 'package:flutter/material.dart';
import 'package:l168/data/core/colors_util.dart';
import 'package:l168/views/pages/home_page.dart';
import 'package:l168/views/pages/play_page.dart';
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

  final pages = [
    const HomePage(),
    const ResultPage(),
    const ReportPage(),
    const SettingPage(),
  ];

  @override
  void initState() {
    pages.add(PlayPage(onDataChanged: onTab,));
    super.initState();
  }

  final PageController _controller = PageController();
  int _selectedIndex = 0;

  void onTab(int index) {
    print('index: $index');
    print('_selectedIndex: $_selectedIndex');
    if (_selectedIndex != index) {
      _controller.jumpToPage(index);
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  final bottomNavigationBarItems = const [
    BottomNavigationBarItem(icon: Icon(CustomIcons.home), label: 'បញ្ជី'),
    BottomNavigationBarItem(icon: Icon(CustomIcons.result), label: 'លទ្ធផល'),
    BottomNavigationBarItem(icon: Icon(CustomIcons.report), label: 'របាយការណ៍'),
    BottomNavigationBarItem(icon: Icon(CustomIcons.setting), label: 'ការកំណត់'),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedIndex != 4,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop && _selectedIndex == 4) {
          onTab(0);
        }

      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _controller,
                /*onPageChanged: onTab,*/
                children: pages,
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Visibility(
                  visible: _selectedIndex == 0,
                  child: GestureDetector(
                    onTap: () {
                      print('xxxxxxxxxx...........tab');
                      onTab(4);
                    },
                    child: Align(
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
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Visibility(
          visible: _selectedIndex != 4,
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            selectedItemColor: appColor,
            unselectedItemColor: Color(0xFFC1BECF),
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
            currentIndex: _selectedIndex > 3 ? 0 : _selectedIndex,
            onTap: onTab,
            items: bottomNavigationBarItems,
          ),
        ),
      ),
    );
  }
}
