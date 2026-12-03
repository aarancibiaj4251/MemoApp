import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:nihongo_memo/core/common/app_theme/app_theme.dart';
import 'package:nihongo_memo/hive/hive_registrar.g.dart';

import 'package:nihongo_memo/features/memos/presentation/pages/memo_directory.dart';
import 'package:nihongo_memo/pages/home.dart';
import 'package:nihongo_memo/pages/onboarding/onboarding.dart';
import 'package:nihongo_memo/core/utils/constants.dart';

Future<void> main() async {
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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: onBoardingBox.isEmpty ?  '/onboarding' : '',
      routes: {
        '': (context) => HomePage(),
        '/onboarding': (context) => Onboarding(),
        '/directory': (context) => MemoDirectory(),
      },
      home:HomePage(),
    );
  }
}