import 'package:get/get.dart';

class BottomNavController extends GetxController {
  // Current tab index
  var currentIndex = 0.obs;

  // Change tab
  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
