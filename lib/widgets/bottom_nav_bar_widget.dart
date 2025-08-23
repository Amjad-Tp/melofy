import 'package:cuberto_bottom_bar/cuberto_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/controller/bottom_nav_controller.dart';
import 'package:melofy/functions/constants.dart';
import 'package:melofy/screens/home_screen.dart';
import 'package:melofy/screens/search_screen.dart';
import 'package:melofy/screens/library_screen.dart';

class BottomNavBarWidget extends StatelessWidget {
  BottomNavBarWidget({super.key});

  final BottomNavController controller = Get.put(BottomNavController());

  final List<Widget> _screens = [HomeScreen(), SearchScreen(), LibraryScreen()];

  final List<TabData> _tabs = [
    TabData(iconData: Icons.home, title: "Home"),
    TabData(iconData: Icons.search, title: "Search"),
    TabData(iconData: Icons.library_music, title: "Library"),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: _screens[controller.currentIndex.value],
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: CubertoBottomBar(
            selectedTab: controller.currentIndex.value,
            tabs: _tabs,
            onTabChangedListener: (index, title, color) {
              controller.changeTab(index);
            },
            barBorderRadius: borderRadius20,
          ),
        ),
      );
    });
  }
}
