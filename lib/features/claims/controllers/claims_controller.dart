import 'package:get/get.dart';


class ClaimsController extends GetxController {
  static ClaimsController get instance => Get.find();

  RxInt currentPageIndex = 0.obs;

  void tabBarButtonClicked(int index) {
    currentPageIndex.value = index;
  }
}
