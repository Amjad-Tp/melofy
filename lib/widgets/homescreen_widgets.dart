import 'package:flutter/material.dart';
import 'package:melofy/functions/constants.dart';

class HomescreenWidgets {
  Row appbar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        appbarbutton('assets/images/music-menu-icon.png', () {}),
        Text(
          'Melofy',
          style: TextStyle(color: whiteColor, fontWeight: fw600, fontSize: 18),
        ),
        // appbarbutton('assets/images/search-icon.png', () {}),
      ],
    );
  }

  InkWell appbarbutton(String imagePath, VoidCallback navigation) {
    return InkWell(
      onTap: navigation,
      customBorder: const CircleBorder(),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Image.asset(imagePath, width: 30),
      ),
    );
  }
}
