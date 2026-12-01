import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:portfolio/cyclesprout_screen.dart';
import 'package:portfolio/dailynotif_screen.dart';
import 'package:portfolio/top_page.dart';
import 'package:portfolio/url_strategy_stub.dart'
    if (dart.library.html) 'package:portfolio/url_strategy_web.dart';

void main() {
  // アドレスを /portfolio/dailynotif のようにする
  configureUrl();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      // Localization 設定を追加
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en', ''), // English
        Locale('ja', ''), // Japanese
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // 今の紹介ページを、このパスのアドレスで開く
      initialRoute: '/',
      routes: {
        '/': (context) => const TopPage(),
        '/dailynotif': (context) => const DailyNotifScreen(),
        '/cyclesprout': (context) => const CycleSproutScreen(),
      },
    );
  }
}
