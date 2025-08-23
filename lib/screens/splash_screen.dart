import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/functions/status_bar_color.dart';
import 'package:melofy/screens/login_screen.dart';
import 'package:melofy/widgets/bottom_nav_bar_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    statusBarColor();
    Future.delayed(const Duration(seconds: 1), () {
      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // User already logged in > Go to Home
        Get.off(() => BottomNavBarWidget());
      } else {
        // User not logged in > Go to Login
        Get.off(() => const LoginScreen());
      }
    });
    return Scaffold(
      body: Center(
        child: Image.asset('assets/images/logo-radius.png', width: 100),
      ),
    );
  }
}
