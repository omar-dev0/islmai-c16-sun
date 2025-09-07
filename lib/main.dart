import 'package:flutter/material.dart';
import 'package:islami_c16/modules/layout/home.dart';
import 'package:islami_c16/modules/splash_screen/splash_screen.dart';
import 'package:islami_c16/modules/sura_detailes/sura_detailes.dart';

void main() {
  runApp(Islami());
}

class Islami extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (_) => SplashScreen(),
        Home.route: (_) => Home(),
        SuraDetailes.route: (_) => SuraDetailes(),
      },
    );
  }
}
