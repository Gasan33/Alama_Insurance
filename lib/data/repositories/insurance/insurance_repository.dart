import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../utils/constants/api_constants.dart';
import '../../../utils/http/http_client.dart';
import '../../../utils/local_storage/storage_utility.dart';
import '../../services/exporter.dart';

class InsuranceRepository extends GetxController {
  static InsuranceRepository get instance => Get.find();

  final _token = TLocalStorage().readData("TOKEN");

  /// ---------------------------- API Helpers ----------------------------
  final Map<String, String> _defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<Map<String, dynamic>> _handlePostRequest(
    String endpoint,
    Map<String, dynamic> body, {
    Map<String, String>? headersOverride,
  }) async {
    try {
      final response = await THttpHelper.post(
        endpoint,
        body,
        headersOverride ?? _defaultHeaders,
      );
      if (kDebugMode) debugPrint("[$endpoint]\n$response");
      return response;
    } catch (error) {
      Get.back();
      THelperFunctions.showAlert(TTexts.errorTitle.tr, error.toString());
      throw Exception('Failed to load data.');
    }
  }

  /// ---------------------------- Insurance API Calls ----------------------------

  Future<Map<String, dynamic>> submitNewInsurancePlan({
    // required int customerId,
    required String brand,
    required String model,
    required String color,
    required int manufacturingYear,
    required String vehiclePossessionCertificate,
    required int seatCount,
    required int passengerCapacity,
    required int truckLoadTon,
    required double estimatedValue,
    required double requestedInsuranceAmount,
    required String trafficNumber,
    required String engineNumber,
    required String chassisNumber,
    required bool isOwned,
    required bool isRegistered,
    required String garageAddress,
    required bool isInGoodCondition,
    required String insuranceType,
    required String purposeOfUse,
    required String goodsType,
    required bool isForHire,
    required bool isDangerousGoods,
    required int passengerCount,
    required int driverCount,
    required bool hasDriverOrOwnerDisability,
    required String previousInsuranceCompany,
    required DateTime previousInsuranceDate,
    required String previousInsuranceType,
    required bool wasPolicyCancelled,
    required bool wasPolicyRejected,
    required bool wasPremiumIncreased,
    required bool wasLossShared,
    required String specificDriverNames,
    required bool coverageWar,
    required bool coverageRiots,
    required bool coverageNaturalDisasters,
    required String accidentHistory,
    required bool additionalDriverCoverage,
    required bool passengerCoverage,
    required int passengerCoveredCount,
    required bool radioCoverage,
    required DateTime insuranceStartDate,
    required DateTime insuranceEndDate,
    required bool transportsGoodsOrPassengersForHire,
    required int garageVehicleCount,
    required String disabilityOrIllness,
    required bool hasCriminalRecord,
    required bool wasVehiclePreviouslyInsured,
    required bool wantsSpecificDriversDiscount,
  }) {
    final body = {
      // "customerId": 19,
      "vehicle": {
        "brand": brand,
        "model": model,
        "manufacturingYear": manufacturingYear,
        "seatCount": seatCount,
        "passengerCapacity": passengerCapacity,
        "truckLoadTon": truckLoadTon,
        "estimatedValue": estimatedValue,
        "requestedInsuranceAmount": requestedInsuranceAmount,
        "trafficNumber": trafficNumber,
        "engineNumber": engineNumber,
        "chassisNumber": chassisNumber,
        "isOwned": isOwned,
        "isRegistered": isRegistered,
        "garageAddress": garageAddress,
        "isInGoodCondition": isInGoodCondition,
        "color": color,
        "vehiclePossessionCertificate": vehiclePossessionCertificate,
      },
      "insurance": {
        "insuranceType": insuranceType,
        "purposeOfUse": purposeOfUse,
        "goodsType": goodsType,
        "isForHire": isForHire,
        "isDangerousGoods": isDangerousGoods,
        "passengerCount": passengerCount,
        "driverCount": driverCount,
        "hasDriverOrOwnerDisability": hasDriverOrOwnerDisability,
        "previousInsuranceCompany": previousInsuranceCompany,
        "previousInsuranceDate": (previousInsuranceDate?? DateTime.now()).toIso8601String(),
        "previousInsuranceType": previousInsuranceType,
        "wasPolicyCancelled": wasPolicyCancelled,
        "wasPolicyRejected": wasPolicyRejected,
        "wasPremiumIncreased": wasPremiumIncreased,
        "wasLossShared": wasLossShared,
        "specificDriverNames": specificDriverNames,
        "coverageWar": coverageWar,
        "coverageRiots": coverageRiots,
        "coverageNaturalDisasters": coverageNaturalDisasters,
        "accidentHistory": accidentHistory,
        "additionalDriverCoverage": additionalDriverCoverage,
        "passengerCoverage": passengerCoverage,
        "passengerCoveredCount": passengerCoveredCount,
        "radioCoverage": radioCoverage,
        "insuranceStartDate": (insuranceStartDate?? DateTime.now()).toIso8601String(),
        "insuranceEndDate": (insuranceEndDate?? DateTime.now()).toIso8601String(),
        "transportsGoodsOrPassengersForHire":
            transportsGoodsOrPassengersForHire,
        "garageVehicleCount": garageVehicleCount,
        "disabilityOrIllness": disabilityOrIllness,
        "hasCriminalRecord": hasCriminalRecord,
        "wasVehiclePreviouslyInsured": wasVehiclePreviouslyInsured,
        "wantsSpecificDriversDiscount": wantsSpecificDriversDiscount,
      },
    };
    final headers = {..._defaultHeaders, 'Authorization': 'Bearer $_token'};
    return _handlePostRequest(
      ApiConstants.submitFullInsuranceEndPoint,
      body,
      headersOverride: headers,
    );
  }
}
