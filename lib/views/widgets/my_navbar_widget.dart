import 'package:flutter/material.dart';
import 'package:l168/custom_icons_icons.dart';
import 'package:l168/data/notifiers.dart';

@Deprecated("No usage")
class MyNavbarWidget extends StatelessWidget {
  const MyNavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, value, child) {
        return BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF3D72B4),
          unselectedItemColor: Color(0xFFC1BECF),
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          currentIndex: value,
          onTap: (value) {
            selectedPageNotifier.value = value;
          },
          items: [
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
          ],
        );
      },
    );
  }
}
