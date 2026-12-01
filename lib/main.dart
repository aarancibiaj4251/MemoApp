import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:nihongo_memo/hive/hive_registrar.g.dart';

import 'package:nihongo_memo/pages/directory.dart';
import 'package:nihongo_memo/pages/home.dart';
import 'package:nihongo_memo/pages/onboarding/onboarding.dart';
import 'package:nihongo_memo/utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox(MEMO_ENTITY);
  await Hive.openBox(ON_BOARDING_ENTITY);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final onBoardingBox = Hive.box(ON_BOARDING_ENTITY);

  ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
          brightness: brightness,
          fontFamily: 'Cause'
        );
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildTheme(Brightness.light),
      debugShowCheckedModeBanner: false,
      initialRoute: onBoardingBox.isEmpty ?  '/onboarding' : '',
      routes: {
        '': (context) => HomePage(),
        '/onboarding': (context) => Onboarding(),
        '/directory': (context) => Directory(),
      },
      home:HomePage(),
    );
  }
}