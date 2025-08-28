import 'package:alama/utils/constants/text_strings.dart';
import 'package:alama/utils/helpers/helper_functions.dart';
import 'package:alama/utils/popups/general_popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ApproximatePriceController extends GetxController {
  static ApproximatePriceController get instance => Get.find();

  // Text controllers
  final insuranceAmountController = TextEditingController();
  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final manufactureYearController = TextEditingController();
  final kmController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final RxString selectedBrand = ''.obs;

  // State
  var condition = TTexts.conditionGood.tr.obs;
  var fuelType = TTexts.fuelPetrol.tr.obs;
  var addons = <String, bool>{
    TTexts.addonNavigation.tr: false,
    TTexts.addonLeatherSeats.tr: false,
    TTexts.addonSunroof.tr: false,
  }.obs;

  var loading = false.obs;
  var estimatedPrice = RxnDouble();
  var minPrice = RxnDouble();
  var maxPrice = RxnDouble();

  // تفاصيل التأمين
  var insuranceDetails = RxMap<String, double>({});

  // Brand factor
  final brandFactor = {
    'Toyota': 1.0,
    'Honda': 0.95,
    'BMW': 1.4,
    'Mercedes': 1.5,
  };

  // Estimate price logic
  Future<void> estimatePrice() async {
    if (!formKey.currentState!.validate()) {
      TLoaders.warningSnackBar(
        message: TTexts.msgFillRequiredFields.tr,
        title: TTexts.titleEmptyFields.tr,
      );
      return;
    }

    loading.value = true;
    await Future.delayed(const Duration(milliseconds: 700));

    final brand = brandController.text.trim();
    final year =
        int.tryParse(manufactureYearController.text) ?? DateTime.now().year;
    final km = double.tryParse(kmController.text) ?? 0.0;

    final currentYear = DateTime.now().year;
    final vehicleAge = (currentYear - year).clamp(0, 30);

    double basePrice = double.parse(insuranceAmountController.text.trim());
    basePrice *= (1 - 0.06 * vehicleAge);

    final brandKey = brandFactor.keys.firstWhere(
          (k) => brand.toLowerCase().contains(k.toLowerCase()),
      orElse: () => '',
    );
    final brandMultiplier =
    brandKey.isNotEmpty ? brandFactor[brandKey]! : 1.0;
    basePrice *= brandMultiplier;

    final kmPenalty = (km / 10000) * 0.03;
    basePrice *= (1 - kmPenalty).clamp(0.5, 1.0);

    final conditionMultiplier = {
      TTexts.conditionExcellent.tr: 1.05,
      TTexts.conditionGood.tr: 1.0,
      TTexts.conditionAverage.tr: 0.9,
      TTexts.conditionNeedsRepair.tr: 0.75,
    }[condition.value] ??
        1.0;
    basePrice *= conditionMultiplier;

    if (fuelType.value == TTexts.fuelHybrid.tr ||
        fuelType.value == TTexts.fuelElectric.tr) {
      basePrice *= 1.07;
    }

    double addonsValue = 0.0;
    addons.forEach((k, v) {
      if (v) addonsValue += 1500;
    });

    final estimated = basePrice + addonsValue;
    final spread = estimated * 0.055;

    estimatedPrice.value = estimated.clamp(1000, 9999999);
    minPrice.value =
        (estimatedPrice.value! - spread).clamp(500, double.infinity);
    maxPrice.value =
        (estimatedPrice.value! + spread).clamp(500, double.infinity);

    // حساب التأمين بعد تقدير السعر
    insuranceDetails.value =
        THelperFunctions().calculateInsurance(double.parse(insuranceAmountController.text.trim()));

    loading.value = false;
  }

  void reset() {
    estimatedPrice.value = null;
    minPrice.value = null;
    maxPrice.value = null;
    insuranceDetails.clear();
  }


  @override
  void onClose() {
    brandController.dispose();
    modelController.dispose();
    manufactureYearController.dispose();
    kmController.dispose();
    super.onClose();
  }
}
