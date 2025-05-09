import 'package:flutter/material.dart';
import 'package:l168/data/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, value, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Image(
              image: AssetImage('assets/images/home.png'),
              fit: BoxFit.cover,
              height: 20,
            ), label: "បញ្ជី"),
            NavigationDestination(icon: Image(
              image: AssetImage('assets/images/result.png'),
              fit: BoxFit.cover,
              height: 20,
            ), label: "លទ្ធផល"),
            NavigationDestination(
              icon: Image(
                image: AssetImage('assets/images/report.png'),
                fit: BoxFit.cover,
                height: 20,
              ),
              label: "របាយការណ៍",
            ),
            NavigationDestination(
              icon: Image(
                image: AssetImage('assets/images/setting.png'),
                fit: BoxFit.cover,
                height: 20,
              ),
              label: "ការកំណត់",
            ),
          ],
          onDestinationSelected: (int index) {
            selectedPageNotifier.value = index;
          },
          selectedIndex: value,
        );
      },
    );
  }
}
