import 'dart:io';

import 'package:alama/data/services/exporter.dart'
    show GlobalKey, FormState, PageController, Curves;
import 'package:get/get.dart';

import '../../../../data/services/app_variables.dart';
import '../../../../utils/constants/text_strings.dart';

class PreviewAndEvaluationFormController extends GetxController {
  static PreviewAndEvaluationFormController get instance => Get.find();
  final previewAndEvaluationFormKey = GlobalKey<FormState>();
  final pageController = PageController(keepPage: false);
  final Rx<int> selectCategoryOption = 0.obs;
  final Rx<int> selectOption = 0.obs;
  Rx<int> currentPageIndex = 0.obs;
  final RxList<RxBool> isFileImage = List.generate(6, (_) => false.obs).obs;
  final RxList<Rx<File?>> fileImages = List<Rx<File?>>.generate(6, (_) =>  File("").obs).obs;
  final RxList<RxString> imagesErrorText = List.generate(6, (_) => "".obs).obs;
final RxString videoErrorText = "".obs;
  final RxBool isVehicleVideoFile = false.obs;
  final Rx<File?> vehicleVideoFile = File("").obs;
  final titles = [
    TTexts.rightSidePhoto.tr,
    TTexts.leftSidePhoto.tr,
    TTexts.frontPhoto.tr,
    TTexts.backPhoto.tr,
    TTexts.insidePhoto.tr,
    TTexts.enginPhoto.tr,
  ];

  void updatePageIndicator(int index) => pageController.animateToPage(
    index,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutSine,
  );

  bool validateUploads() {
    bool isValid = true;

    for(int i =0;i<fileImages.length;i++) {
      if (fileImages[i].value == null || fileImages[i].value!.path.isEmpty) {
      imagesErrorText[i].value = Get.locale == arabic
          ? "يرجى تحميل ${titles[i]}"
          : "Please upload the ${titles[i]}!";
      isValid = false;
    } else {
      imagesErrorText[i].value = "";
    }
    }

    if(vehicleVideoFile.value == null || vehicleVideoFile.value!.path.isEmpty) {
      videoErrorText.value = TTexts.vehicleVideo.tr;
      isValid = false;
    }else{
      videoErrorText.value = "";
    }

    return isValid;
  }


  Future<bool> validatePreviewAndEvaluationForm() async {
    final formValid = previewAndEvaluationFormKey.currentState?.validate() ?? false;
    final uploadsValid = validateUploads();
    return formValid && uploadsValid;
  }
}
