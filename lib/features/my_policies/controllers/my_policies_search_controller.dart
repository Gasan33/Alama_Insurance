import 'package:flutter/foundation.dart';

import '../../../data/services/exporter.dart';

class MyPoliciesSearchController extends GetxController{
  static MyPoliciesSearchController get instance => Get.find();

  final searchController = TextEditingController();
  final searchFormKey = GlobalKey<FormState>();
  final RxString selectedFilter = (TTexts.allLabel.tr).obs;

  List<String> get filterOptions => [TTexts.allLabel.tr, TTexts.activeTitle.tr, TTexts.endedTitle.tr, TTexts.underReviewLabel.tr];

  void setSelectedFilter(String value) {
    selectedFilter.value = value;
    // Call your filter logic here
    if (kDebugMode) {
      print('Selected filter: $value');
    }
  }

  void onSearchChanged(String value) {
    // Handle live search filtering
    if (kDebugMode) {
      print('Search input: $value');
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}