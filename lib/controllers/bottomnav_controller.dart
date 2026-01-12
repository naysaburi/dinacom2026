import 'package:get/get.dart';

class BottomNavController extends GetxController {
  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null && args is int) {
      currentIndex.value = args;
    }
  }
}
