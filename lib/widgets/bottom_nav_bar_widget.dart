import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/controller/bottom_nav_controller.dart';
import 'package:melofy/functions/constants.dart';
import 'package:melofy/screens/home_screen.dart';
import 'package:melofy/screens/search_screen.dart';
import 'package:melofy/screens/library_screen.dart';
import 'package:melofy/widgets/custom_container.dart';

class BottomNavBarWidget extends StatelessWidget {
  BottomNavBarWidget({super.key});

  final BottomNavController controller = Get.put(BottomNavController());

  final List<Widget> _screens = [HomeScreen(), SearchScreen(), LibraryScreen()];

  // final Color whiteColor = whiteColor;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Obx(() {
      return Scaffold(
        body: _screens[controller.currentIndex.value],
        bottomNavigationBar: CustomContainer(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: width * 0.15, vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [cyan.withValues(alpha: .6), transparent],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _tabButton(
                index: 0,
                imagePath: 'assets/images/bottom-nav/home-trans.png',
                label: 'Home',
                activeImage: 'assets/images/bottom-nav/home.png',
              ),
              _tabButton(
                index: 1,
                imagePath: 'assets/images/bottom-nav/search-1-trans.png',
                label: 'Search',
                activeImage: 'assets/images/bottom-nav/search-1.png',
              ),
              _tabButton(
                index: 2,
                imagePath: 'assets/images/bottom-nav/library-trans.png',
                label: 'Library',
                activeImage: 'assets/images/bottom-nav/library.png',
              ),
            ],
          ),
        ),
      );
    });
  }

  /// Tab button with ripple + zoom animation
  Widget _tabButton({
    required int index,
    required String imagePath,
    required String activeImage,
    required String label,
  }) {
    bool isActive = controller.currentIndex.value == index;
    double imageWidth = 28;
    double fontSize = 10;

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: AnimatedScale(
        scale: isActive ? 1.1 : 1.0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        child: SizedBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon(
              //   icon,
              //   color: isActive ? whiteColor : whiteColor.withValues(alpha: .6),
              //   size: iconSize,
              // ),
              Image.asset(
                isActive ? activeImage : imagePath,
                width: imageWidth,
              ),
              cSizedBox5,
              Text(
                label,
                style: TextStyle(
                  color: isActive
                      ? whiteColor
                      : whiteColor.withValues(alpha: .7),
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
