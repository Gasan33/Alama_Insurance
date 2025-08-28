import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

class RenewVehicleInfoController extends GetxController {
  static RenewVehicleInfoController get instance => Get.find();

  final GlobalKey<FormState> vehicleInfoFormKey = GlobalKey<FormState>();

  /// Text Controllers
  final vehicleBrandController = TextEditingController();
  final vehicleTypeController = TextEditingController();
  final manufactureYearController = TextEditingController();
  final seatCountController = TextEditingController();
  final passengerCountController = TextEditingController();
  final tonnageController = TextEditingController();
  final currentPriceController = TextEditingController();
  final insuranceAmountController = TextEditingController();
  final trafficNumberController = TextEditingController();
  final vehicleColorController = TextEditingController();
  final engineNumberController = TextEditingController();
  final chassisNumberController = TextEditingController();
  final insuranceTypeController = TextEditingController();
  final licensedDriversController = TextEditingController();
  final garageAddressController = TextEditingController();
  final carsInGarageController = TextEditingController();
  final cargoTypeController = TextEditingController();
  final numberOfPassengersController = TextEditingController();
  final freightTypeController = TextEditingController();
  final disabilityController = TextEditingController();
  final previousInsuranceCompanyController = TextEditingController();
  final previousInsuranceDateController = TextEditingController();
  final selectedDriversDiscountController = TextEditingController();
  final previousIncidentsController = TextEditingController();
  final freeTransportedPersonsNumberController = TextEditingController();
  final insuranceFromDateController = TextEditingController();
  final insuranceToDateController = TextEditingController();
  final submissionDateController = TextEditingController();
  final applicantNameController = TextEditingController();

  /// Observables
  final RxString selectedBrand = ''.obs;
  final RxString selectedType = ''.obs;

  final RxInt isCarRegisteredWithYourNameOption = (-1).obs;
  final RxInt doYouTransportGoods = (-1).obs;
  final RxInt transportHazardous = (-1).obs;
  final RxInt isCarInGoodCondition = (-1).obs;
  final RxInt hasIllnessOrDisability = (-1).obs;
  final RxInt hasDriverBeenConvicted = (-1).obs;
  final RxInt wasCarInsuredBefore = (-1).obs;
  final RxInt selectedDriversDiscount = (-1).obs;

  final RxString selectedPurposeOfUse = ''.obs;
  final RxString insuranceType = ''.obs;
  final RxString previousInsuranceType = ''.obs;

  final RxDouble numberOfPassengersContainerHeight = 0.0.obs;
  final RxDouble freightTransportTypeContainerHeight = 0.0.obs;

  final RxBool showCargoTypeField = false.obs;
  final RxBool showPassengerNumberField = false.obs;

  /// Previous Insurance Experience
  final RxBool terminatedContract = false.obs;
  final RxBool companyRefused = false.obs;
  final RxBool installmentIncreased = false.obs;
  final RxBool lossSharingRequired = false.obs;

  /// Optional Coverages
  final RxBool warCoverage = false.obs;
  final RxBool riotCoverage = false.obs;
  final RxBool naturalDisastersCoverage = false.obs;
  final RxBool carDriverCoverage = false.obs;
  final RxBool freeTransportedPersonsCoverage = false.obs;
  final RxBool radioRecorderCoverage = false.obs;

  /// Policy Agreement
  final RxBool privacyPolicy = false.obs;

  /// Signature
  final SignatureController agentSignatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: const Color(0xFF000000),
    exportBackgroundColor: const Color(0xFFFFFFFF),
  );

  final SignatureController applicantSignatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: const Color(0xFF000000),
    exportBackgroundColor: const Color(0xFFFFFFFF),
  );

  final Rx<Uint8List?> imageBytes = Rx<Uint8List?>(null);

  final RxBool isFileImage = false.obs;
  final Rx<File?> fileImages = File("").obs;
  /// Methods
  void updatePurposeOfUseFields(String selectedValue) {
    selectedPurposeOfUse.value = selectedValue;
    showCargoTypeField.value = false;
    showPassengerNumberField.value = false;
    cargoTypeController.clear();
    numberOfPassengersController.clear();

    if (selectedValue.contains('Freight Transport')) {
      showCargoTypeField.value = true;
    } else if (selectedValue.contains('Passenger Transport')) {
      showPassengerNumberField.value = true;
    }
  }

  Future<void> saveSignature() async {
    if (agentSignatureController.isNotEmpty) {
      final data = await agentSignatureController.toPngBytes();
      imageBytes.value = data;
    }
  }

  void clearSignature() {
    agentSignatureController.clear();
    imageBytes.value = null;
  }

  @override
  void onClose() {
    /// Dispose all controllers
    vehicleBrandController.dispose();
    vehicleTypeController.dispose();
    manufactureYearController.dispose();
    seatCountController.dispose();
    passengerCountController.dispose();
    tonnageController.dispose();
    currentPriceController.dispose();
    insuranceAmountController.dispose();
    trafficNumberController.dispose();
    engineNumberController.dispose();
    chassisNumberController.dispose();
    insuranceTypeController.dispose();
    licensedDriversController.dispose();
    garageAddressController.dispose();
    carsInGarageController.dispose();
    cargoTypeController.dispose();
    numberOfPassengersController.dispose();
    freightTypeController.dispose();
    disabilityController.dispose();
    previousInsuranceCompanyController.dispose();
    previousInsuranceDateController.dispose();
    selectedDriversDiscountController.dispose();
    previousIncidentsController.dispose();
    freeTransportedPersonsNumberController.dispose();
    insuranceFromDateController.dispose();
    insuranceToDateController.dispose();
    submissionDateController.dispose();
    applicantNameController.dispose();

    agentSignatureController.dispose();
    applicantSignatureController.dispose();

    super.onClose();
  }
}
