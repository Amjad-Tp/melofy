import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/controller/auth_controller.dart';
import 'package:melofy/functions/constants.dart';
import 'package:melofy/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  Get.put(AuthController());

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
