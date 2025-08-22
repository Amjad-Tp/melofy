import 'package:flutter/material.dart';
import 'package:melofy/functions/constants.dart';
import 'package:melofy/functions/status_bar_color.dart';
import 'package:melofy/widgets/homescreen_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homescreenWidgets = HomescreenWidgets();
    statusBarColor();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: screenPadding,
          child: Column(children: [homescreenWidgets.appbar()]),
        ),
      ),
    );
  }
}
