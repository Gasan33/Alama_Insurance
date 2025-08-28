
import 'dart:io';

import 'package:alama/data/services/exporter.dart'
    show PageController, Curves, TextEditingController;
import 'package:get/get.dart';

class RenewQuoteAndPaymentFormController extends GetxController {
  static RenewQuoteAndPaymentFormController get instance => Get.find();
  final billNumberController = TextEditingController();
  final pageController = PageController(keepPage: false);
  final Rx<int> selectCategoryOption = 0.obs;
  final Rx<int> selectOption = 0.obs;
  Rx<int> currentPageIndex = 0.obs;
  Rx<bool> showPaymentMethod = false.obs;
  RxInt isPaidIndex = (-1).obs;
  final RxBool isBillNumberFileImage = false.obs;
  final Rx<File?> billNumberImage = File("").obs;
  void updatePageIndicator(int index) => pageController.animateToPage(
    index,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutSine,
  );
}
