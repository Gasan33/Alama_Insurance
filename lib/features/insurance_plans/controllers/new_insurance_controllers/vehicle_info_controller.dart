import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

import '../../../../utils/local_storage/insurance_local_db.dart';
import '../../../../utils/local_storage/storage_utility.dart';
import '../../../../utils/local_storage/user_local_db.dart';
import '../../../../utils/local_storage/vehicle_info_local_db.dart';
import '../../models/new_insurance_models/insurance_model.dart';
import '../../models/new_insurance_models/vehicle_model.dart';

class VehicleInfoController extends GetxController {
  static VehicleInfoController get instance => Get.find();

  final GlobalKey<FormState> vehicleInfoFormKey = GlobalKey<FormState>();

  /// Models
  final Rx<VehicleModel> vehicleModel = (VehicleModel.empty()).obs;
  final Rx<InsuranceModel> insuranceModel = (InsuranceModel.empty()).obs;

  /// --- Vehicle Controllers ---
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
  final vehicleSearchCertificateController = TextEditingController();
  final garageAddressController = TextEditingController();
  final carsInGarageController = TextEditingController();

  /// --- Insurance Controllers ---
  final insuranceTypeController = TextEditingController();
  final licensedDriversController = TextEditingController();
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
  final RxString selectedPurposeOfUse = ''.obs;
  final RxString insuranceType = ''.obs;
  final RxString previousInsuranceType = ''.obs;

  /// Toggles
  final RxInt isCarRegisteredWithYourName = (-1).obs;
  final RxInt doYouTransportGoods = (-1).obs;
  final RxInt transportHazardous = (-1).obs;
  final RxInt isCarInGoodCondition = (-1).obs;
  final RxInt hasIllnessOrDisability = (-1).obs;
  final RxInt hasDriverBeenConvicted = (-1).obs;
  final RxInt wasCarInsuredBefore = (-1).obs;
  final RxInt selectedDriversDiscount = (-1).obs;

  final RxBool showCargoTypeField = false.obs;
  final RxBool showPassengerNumberField = false.obs;

  /// Insurance Experiences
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
  final RxBool signatureIsEmpty = false.obs;
  final RxBool loading = false.obs;

  /// Policy Agreement
  final RxBool privacyPolicy = false.obs;

  /// Signatures
  final SignatureController agentSignatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  final SignatureController applicantSignatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  final Rx<Uint8List?> imageBytes = Rx<Uint8List?>(null);

  /// Vehicle Certificate File
  final RxBool hasVehicleSearchCertificateImage = false.obs;
  final Rx<File?> vehicleSearchCertificateFile = Rx<File?>(null);
  final RxString vehicleSearchCertificateErrorText = ''.obs;



  /// Purpose of Use Logic
  void updatePurposeOfUseFields(String value) {
    selectedPurposeOfUse.value = value;
    showCargoTypeField.value = value.contains('Freight Transport');
    showPassengerNumberField.value = value.contains('Passenger Transport');
    if (!showCargoTypeField.value) cargoTypeController.clear();
    if (!showPassengerNumberField.value) numberOfPassengersController.clear();
  }

  /// Signatures
  Future<void> saveSignature() async {
    if (agentSignatureController.isNotEmpty) {
      imageBytes.value = await agentSignatureController.toPngBytes();
    }
  }

  void clearSignature() {
    agentSignatureController.clear();
    imageBytes.value = null;
  }




  @override
  void onInit() {
    super.onInit();
    _loadVehicleData();
  }

  /// Load Vehicle & Insurance Data from Local DB
  Future<void> _loadVehicleData() async {
    try {
loading.value=true;
      final vehicleInfo = await VehicleInfoLocalDb().getVehicleInfoFromLocal();
      final insuranceInfo = await InsuranceInfoLocalDb().getInsuranceInfoFromLocal();

      if (vehicleInfo != null ) {
        vehicleModel.value = vehicleInfo;
        await _fillVehicleInfoControllersFromModels(vehicleInfo);
      }if (insuranceInfo != null)  {
        insuranceModel.value = insuranceInfo;
        await _fillInsuranceInfoControllersFromModels(insuranceInfo);
      }
      loading.value=false;
    } catch (e) {
      loading.value=false;
      debugPrint("❌ VehicleInfoController: Failed to load data → $e");
    }
  }

  /// Fill Controllers from Models
  Future<void> _fillVehicleInfoControllersFromModels(
      VehicleModel v,
      ) async {
    selectedBrand.value = v.brand ?? "";
    selectedType.value = v.model ?? "";
    vehicleColorController.text = v.color ?? "";
    manufactureYearController.text = v.manufacturingYear?.toString() ?? "";
    seatCountController.text = v.seatCount?.toString() ?? "0";
    passengerCountController.text = v.passengerCapacity?.toString() ?? "0";
    tonnageController.text = v.truckLoadTon?.toString() ?? "";
    currentPriceController.text = v.estimatedValue?.toString() ?? "";
    insuranceAmountController.text = v.requestedInsuranceAmount?.toString() ?? "";
    trafficNumberController.text = v.trafficNumber ?? "";
    engineNumberController.text = v.engineNumber ?? "";
    chassisNumberController.text = v.chassisNumber ?? "";
    vehicleSearchCertificateController.text = v.vehiclePossessionCertificate ?? "";
    isCarRegisteredWithYourName.value = v.isOwned == true ? 0 : 1;
    isCarInGoodCondition.value = v.isInGoodCondition == true ? 0 : 1;
    garageAddressController.text = v.garageAddress ?? "";

    // Load saved image path from local storage
    final vehicleSearchCertificatePath = await TLocalStorage().readData("VEHICLE_SEARCH_CERTIFICATE");
    if (vehicleSearchCertificatePath != null) {
      final file = File(vehicleSearchCertificatePath);
      if (await file.exists()) {
        vehicleSearchCertificateFile.value = file;
        hasVehicleSearchCertificateImage.value = true;
      } else {
        // clear invalid storage
        TLocalStorage().removeData("VEHICLE_SEARCH_CERTIFICATE");
      }
    }



  }

  Future<void> _fillInsuranceInfoControllersFromModels(
      InsuranceModel i,
      )async{
    /// Insurance fields...
    insuranceType.value = i.insuranceType ?? "";
    selectedPurposeOfUse.value = i.purposeOfUse ?? "";
    numberOfPassengersController.text = i.passengerCount?.toString() ?? "";
    freightTypeController.text = i.goodsType ?? "";
    doYouTransportGoods.value = i.transportsGoodsOrPassengersForHire == true ? 0 : 1;
    transportHazardous.value = i.isDangerousGoods == true ? 0 : 1;
    hasIllnessOrDisability.value = i.hasDriverOrOwnerDisability == true ? 0 : 1;
    licensedDriversController.text = i.specificDriverNames ?? "";
    carsInGarageController.text = i.garageVehicleCount?.toString() ?? "";
    disabilityController.text = i.disabilityOrIllness ?? "";
    hasDriverBeenConvicted.value = i.hasCriminalRecord == true ? 0 : 1;
    wasCarInsuredBefore.value = i.wasVehiclePreviouslyInsured == true ? 0 : 1;
    previousInsuranceCompanyController.text = i.previousInsuranceCompany ?? "";
    previousInsuranceDateController.text = i.previousInsuranceDate?.toString() ?? "";
    previousInsuranceType.value = i.previousInsuranceType ?? "";
    terminatedContract.value = i.wasPolicyCancelled ?? false;
    companyRefused.value = i.wasPolicyRejected ?? false;
    installmentIncreased.value = i.wasPremiumIncreased ?? false;
    lossSharingRequired.value = i.wasLossShared ?? false;
    selectedDriversDiscount.value = i.wantsSpecificDriversDiscount == true ? 0 : 1;
    selectedDriversDiscountController.text = i.specificDriverNames ?? "";
    warCoverage.value = i.coverageWar ?? false;
    riotCoverage.value = i.coverageRiots ?? false;
    naturalDisastersCoverage.value = i.coverageNaturalDisasters ?? false;
    previousIncidentsController.text = i.accidentHistory ?? "";
    carDriverCoverage.value = i.additionalDriverCoverage ?? false;
    freeTransportedPersonsCoverage.value = i.passengerCoverage ?? false;
    freeTransportedPersonsNumberController.text = i.passengerCoveredCount?.toString() ?? "";
    radioRecorderCoverage.value = i.radioCoverage ?? false;
    insuranceFromDateController.text = i.insuranceStartDate?.toString() ?? "";
    insuranceToDateController.text = i.insuranceEndDate?.toString() ?? "";
    applicantNameController.text = await UserLocalDB().getOneField("fullName") ?? "";
    submissionDateController.text = i.insuranceStartDate?.toString() ?? "";
  }

  @override
  void onClose() {
    /// Dispose all controllers in a loop
    final controllers = [
      vehicleBrandController,
      vehicleTypeController,
      manufactureYearController,
      seatCountController,
      passengerCountController,
      tonnageController,
      currentPriceController,
      insuranceAmountController,
      trafficNumberController,
      vehicleColorController,
      engineNumberController,
      chassisNumberController,
      vehicleSearchCertificateController,
      insuranceTypeController,
      licensedDriversController,
      garageAddressController,
      carsInGarageController,
      cargoTypeController,
      numberOfPassengersController,
      freightTypeController,
      disabilityController,
      previousInsuranceCompanyController,
      previousInsuranceDateController,
      selectedDriversDiscountController,
      previousIncidentsController,
      freeTransportedPersonsNumberController,
      insuranceFromDateController,
      insuranceToDateController,
      submissionDateController,
      applicantNameController,
    ];

    for (final c in controllers) {
      c.dispose();
    }

    agentSignatureController.dispose();
    applicantSignatureController.dispose();

    super.onClose();
  }
}
