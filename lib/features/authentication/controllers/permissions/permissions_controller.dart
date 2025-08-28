import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/local_storage/storage_utility.dart';

class PermissionsController extends GetxController {
  static PermissionsController get instance => Get.find();

  final storage = TLocalStorage();

  /// Carousel index state
  final carousalCurrentIndex = 0.obs;

  /// Carousel controller
  final CarouselSliderController carouselControllerImpl = CarouselSliderController();

  /// Constants
  static const String kStorageIndexKey = "carousalCurrentIndex";
  static const String kStorageFirstTimeKey = "isPermissionsFirstTime";

  @override
  void onReady() {
    final storedIndex = storage.readData(kStorageIndexKey);
    if (storedIndex != null && storedIndex is int) {
      carousalCurrentIndex.value = storedIndex;
    }
    super.onReady();
  }

  /// Update page indicator
  void updatePageIndicator(int index) => carousalCurrentIndex.value = index;

  /// Handle permission response (allow or deny)
  void handlePermission(String key, {required bool isAllowed}) {
    final isLastPage = carousalCurrentIndex.value == 3;

    // Save permission value
    storage.saveData(key, isAllowed);

    if (isLastPage) {
      _finalizePermissions();
    } else {
      _goToNextPage();
    }
  }

  /// Called on "Allow"
  void allow(String key) => handlePermission(key, isAllowed: true);

  /// Called on "Deny"
  void deny(String key) => handlePermission(key, isAllowed: false);

  /// Go to next carousel page
  void _goToNextPage() {
    final nextPage = carousalCurrentIndex.value + 1;
    updatePageIndicator(nextPage);
    carouselControllerImpl.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutSine,
    );
    storage.saveData(kStorageIndexKey, nextPage);
  }

  /// Final step: Save and exit
  void _finalizePermissions() {
    storage.saveData(kStorageIndexKey, carousalCurrentIndex.value);
    storage.saveData(kStorageFirstTimeKey, false);

    if (kDebugMode) {
      debugPrint('✅ Permissions finalized: $kStorageFirstTimeKey = false');
    }

    Navigator.of(Get.context!).pop(); // You can also use `Get.back()`
  }
}
