import 'dart:io';

import 'package:alama/data/services/exporter.dart'
    show GlobalKey, FormState, PageController, Curves;
import 'package:get/get.dart';

class RenewPreviewAndEvaluationFormController extends GetxController {
  static RenewPreviewAndEvaluationFormController get instance => Get.find();
  final previewAndEvaluationFormKey = GlobalKey<FormState>();
  final pageController = PageController(keepPage: false);
  final Rx<int> selectCategoryOption = 0.obs;
  final Rx<int> selectOption = 0.obs;
  Rx<int> currentPageIndex = 0.obs;
  final RxList<RxBool> isFileImage = List.generate(6, (_) => false.obs).obs;
  final RxList<Rx<File?>> fileImages = List<Rx<File?>>.generate(6, (_) =>  File("").obs).obs;

  final RxBool isVehicleVideoFile = false.obs;
  final Rx<File?> vehicleVideoFile = File("").obs;

  void updatePageIndicator(int index) => pageController.animateToPage(
    index,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutSine,
  );
}
