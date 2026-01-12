import 'package:dinacom2026/controllers/bottomnav_controller.dart';
import 'package:get/get.dart';

class BottomnavBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(BottomNavController());
  }

}