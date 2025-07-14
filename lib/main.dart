import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:l168/data/model/home.dart';
import 'package:l168/views/pages/user/login_page.dart';
import 'package:l168/views/widget_tree.dart';
import 'package:provider/provider.dart';

import 'data/di/app_module.dart';
import 'data/interceptor/token_interceptor.dart';

void main() {
  initLocator();
  /*
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // transparent status bar
  ));*/
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // transparent status bar
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );
  /*SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent, // Color for Android
      statusBarBrightness: Brightness.dark // Dark == white status bar -- for IOS.
  ));*/

  initializeDateFormatting('km_KH', null).then((_) => {
    storage.getAccessToken().then((value) {
      final isAuthenticated = value != null;
      runApp(
          ChangeNotifierProvider(
            create: (context) => HomeNotifier(),
            child: MyApp(initialRoute: isAuthenticated? '/home':'/login')),
          );
    },)
  });
  //runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      initialRoute: initialRoute,
      routes: {
        '/login': (context) => LoginPage(),
        '/home': (context) => WidgetTree(),
      },
      //home: WidgetTree(),
    );
  }
}
