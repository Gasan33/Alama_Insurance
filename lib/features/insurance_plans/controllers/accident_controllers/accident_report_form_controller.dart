import 'package:alama/navigation_menu.dart';
import 'package:alama/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/feed_back_screens/success_screen.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/local_storage/storage_utility.dart';

class AccidentReportFormController extends GetxController {
  static AccidentReportFormController get instance => Get.find();

  final pageController = PageController(keepPage: false);

  /// Observables
  RxInt currentPageIndex = 0.obs;
  RxInt selectedCardIndex = 0.obs;
  RxString checkInDateString =
      DateTime.now().toString().split(" ")[0].obs;
  RxString checkOutDateString =
      DateTime.now().add(const Duration(days: 4)).toString().split(" ")[0].obs;
  RxString adultsString = "2".obs;
  RxString childrenString = "1".obs;
  RxString totalString = "3".obs;
  var checkInDate = DateTime.now().add(const Duration(days: 1)).obs;
  var checkOutDate = DateTime.now().add(const Duration(days: 4)).obs;
  RxBool underReview = true.obs;

  bool isEditing = false;

  /// Update Page Index when Page Scroll
  void updatePageIndicator(int index) => currentPageIndex.value = index;

  /// Go to next page or handle final actions
  void nextPage() {
    if (currentPageIndex.value == 2) {
      /// Step before payment → Show Under Review Screen
      underReview.value = true;
      int nextIndex = isEditing ? 3 : currentPageIndex.value + 1;
      _goToPage(nextIndex);
    } else if (currentPageIndex.value == 3) {
      /// Final Step → Success
      _completeProcess();
    } else {
      /// Normal Navigation
      int nextIndex = isEditing ? 3 : currentPageIndex.value + 1;
      _goToPage(nextIndex);
    }
  }

  /// Navigate to previous page
  void back() {
    int previousIndex = currentPageIndex.value - 1;
    if (previousIndex >= 0) {
      _goToPage(previousIndex);
    }
  }

  /// Jump to a specific page (edit mode)
  void goToPage(int index) {
    isEditing = true;
    _goToPage(index);
  }

  /// Internal: Navigate and save index
  void _goToPage(int index) {
    currentPageIndex.value = index;
    TLocalStorage().saveData("ACCIDENT_PAGE_INDEX", index);
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutSine,
    );
  }

  /// Internal: Final success action
  void _completeProcess() {
    currentPageIndex.value = 0;
    underReview.value = false;
    TLocalStorage().saveData("ACCIDENT_PAGE_INDEX", 0);

    Get.offAll(
          () => SuccessScreen(
        image: TImage.success,
        onPressed: () => Get.offAll(() => NavigationMenu()),
        title: TTexts.reportSuccessTitle.tr,
        subTitle: TTexts.reportSuccessSubTitle.tr,
      ),
    );
  }

  @override
  void onReady() {
    int? savedIndex = TLocalStorage().readData("ACCIDENT_PAGE_INDEX");
    if (savedIndex != null && savedIndex >= 0 && savedIndex <= 3) {
      currentPageIndex.value = savedIndex;
      pageController.jumpToPage(savedIndex);
    }
    super.onReady();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
