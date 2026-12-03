import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:nihongo_memo/core/common/app_theme/app_theme.dart';
import 'package:nihongo_memo/features/memos/data/data_sources/local/memos_database.dart';
import 'package:nihongo_memo/hive/hive_registrar.g.dart';

import 'package:nihongo_memo/features/memos/presentation/pages/memo_directory.dart';
import 'package:nihongo_memo/core/pages/home.dart';
import 'package:nihongo_memo/core/pages/onboarding/onboarding.dart';
import 'package:nihongo_memo/core/utils/constants.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final MemosDatabase memosDatabase = MemosDatabase();
  await Hive.initFlutter();
  Hive.registerAdapters();
  await memosDatabase.init();
  await Hive.openBox(ON_BOARDING_ENTITY);
  runApp(ProviderScope(child: MyApp()));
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