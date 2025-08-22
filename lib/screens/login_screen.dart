import 'package:flutter/material.dart';
import 'package:melofy/functions/constants.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/images/logo-transparent.png',
              width: 180,
            ),
          ),
          cSizedBox50,
          const Text(
            'Welcome to Melofy',
            style: TextStyle(
              fontSize: 18,
              fontWeight: fw600,
              color: whiteColor,
            ),
          ),
          cSizedBox10,
          const Text(
            'Here your favourite Songs and Playlists',
            style: TextStyle(color: whiteColor),
          ),
        ],
      ),
    );
  }
}
