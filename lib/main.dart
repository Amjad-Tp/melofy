import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:melofy/functions/constants.dart';
import 'package:melofy/screens/splash_screen.dart';

void main() {
  runApp(Melofy());
}

class Melofy extends StatelessWidget {
  const Melofy({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: scaffoldBackground,
        // textTheme: GoogleFonts.notoSansTextTheme(),
        fontFamily: 'poppins',
      ),

      home: SplashScreen(),
    );
  }
}
