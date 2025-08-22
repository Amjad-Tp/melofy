import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/functions/status_bar_color.dart';
import 'package:melofy/screens/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    statusBarColor();
    Future.delayed(Duration(seconds: 1), () => Get.to(() => LoginScreen()));
    return Scaffold(
      body: Center(child: Image.asset('assets/images/logo.png', width: 100)),
    );
  }
}
