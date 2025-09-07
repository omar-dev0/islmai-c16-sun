import 'package:flutter/material.dart';
import 'package:islami_c16/core/theme/app_colors.dart';
import 'package:islami_c16/modules/layout/home.dart';

class SplashScreen extends StatefulWidget {
  static const String route = 'lol';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushNamedAndRemoveUntil(context, Home.route, (_) => false);
      //hahCode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Center(child: Image.asset('assets/images/splash_logo.png')),
            Spacer(),
            SafeArea(child: Image.asset('assets/images/route.png', width: 250)),
          ],
        ),
      ),
    );
  }
}
