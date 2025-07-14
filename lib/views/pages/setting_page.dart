import 'package:flutter/material.dart';
import 'package:l168/views/pages/agency/agency_page.dart';
import 'package:l168/views/pages/bluetooth_device_list_page.dart';
import 'package:l168/views/pages/lottery/lottery_channel_page.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../widgets/lottery_widget.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage>
    with AutomaticKeepAliveClientMixin {
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: GridView.count(
            primary: false,
            padding: const EdgeInsets.all(20),
            crossAxisCount: 3,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LotteryChannelPage(),
                    ),
                  );
                },
                child: Card(
                  color: Color.fromARGB(200, 47, 193, 132),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.text_format, color: Colors.white),
                        Text("ប៉ុស្តន៍", style: _getTextStyle()),
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BluetoothDeviceListPage()),
                    //MaterialPageRoute(builder: (context) => BluetoothPage()),
                  );
                },
                child: Card(
                  color: Color.fromARGB(178, 60, 195, 242),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.print, color: Colors.white),
                        Text("ម៉ាសុីនព្រីន", style: _getTextStyle()),
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _showLotteries(),
                child: Card(
                  color: Color.fromARGB(100, 244, 161, 231),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.punch_clock, color: Colors.white),
                        Text("ម៉ោងបិទ", style: _getTextStyle()),
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AgencyPage()),
                  );
                },
                child: Card(
                  color: Color.fromARGB(189, 255, 128, 55),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.person_3, color: Colors.white),
                        Text("ភ្នាក់ងារ", style: _getTextStyle()),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        //Text('L168', style: TextStyle(color: Colors.black54, fontSize: 18, fontWeight: FontWeight.bold),),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _packageInfo.version,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.blue[700],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;

  TextStyle _getTextStyle() {
    return TextStyle(
      fontSize: 18,
      color: Colors.white,
      fontWeight: FontWeight.w500,
    );
  }

  void _showLotteries() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      builder: (BuildContext context) {
        return LotteryWidget();
      },
    );
  }
}
