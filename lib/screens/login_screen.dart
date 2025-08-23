import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/controller/auth_controller.dart';
import 'package:melofy/functions/constants.dart';
import 'package:melofy/widgets/custom_container.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 350),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //--- image
              Center(
                child: Image.asset(
                  'assets/images/logo-transparent.png',
                  width: 180,
                ),
              ),
              cSizedBox50,
              //--- welcome text
              const Text(
                'Welcome to Melofy',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: fw600,
                  color: whiteColor,
                ),
              ),
              //--- small text
              cSizedBox10,
              const Text(
                'Here your favourite Songs and Playlists',
                style: TextStyle(color: whiteColor),
              ),
              cSizedBox50,
              //--- row of platform login button
              rowOfButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Row rowOfButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Google
        platformLoginButton(
          'assets/images/google-icon.png',
          () => Get.find<AuthController>().signInWithGoogle(),
        ),
        cSizedBoxWidth20,
        // Facebook
        platformLoginButton('assets/images/facebook.png', () {}),
        cSizedBoxWidth20,
        // Twitter X
        platformLoginButton('assets/images/twitter-x.png', () {}),
        cSizedBoxWidth20,
      ],
    );
  }

  GestureDetector platformLoginButton(String imagePath, VoidCallback function) {
    return GestureDetector(
      onTap: function,
      child: CustomContainer(
        width: 50,
        height: 50,
        // padding: const EdgeInsets.all(5),
        child: Image.asset(imagePath),
      ),
    );
  }
}
