
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../utils/constants/api_constants.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../../utils/http/http_client.dart';
import '../../../utils/local_storage/storage_utility.dart';

/// Repository class for user-related operations
class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final Map<String, String> _defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${TLocalStorage().readData("TOKEN")}',
  };


  Future<Map<String, dynamic>> _handlePutRequest(
      String endpoint,
      Map<String, dynamic> body, {
        Map<String, String>? headersOverride,
      }) async {
    try {
      final token =TLocalStorage().readData("TOKEN");
      final headers = {
        ..._defaultHeaders, // spread operator copies existing headers
        'Authorization': 'Bearer $token',
      };
      final response = await THttpHelper.put(
        endpoint,
        body,
        headersOverride ?? headers,
      );
      if (kDebugMode) debugPrint("[$endpoint]\n$response");
      return response;
    } catch (error) {
      Get.back();
      THelperFunctions.showAlert(TTexts.errorTitle.tr, error.toString());
      throw Exception('Failed to load data.');
    }
  }

  /// Function to fetch user details based on user ID.
  // Future<Map<String, dynamic>>
  Future<Map<String, dynamic>>  fetchUserDetails() async {
    try {
      final token =TLocalStorage().readData("TOKEN");
      final headers = {
        ..._defaultHeaders, // spread operator copies existing headers
        'Authorization': 'Bearer $token',
      };
      final response =
          await THttpHelper.get(ApiConstants.profileEndPoint, headers);
      if (kDebugMode) {
        print("response is : \n$response");
      }
      return response;
    } catch (error) {
      Get.back();
      THelperFunctions.showAlert("Error", error.toString());
      throw Exception('Failed to load data.');
    }
  }

  Future<Map<String, dynamic>> updateUserDetails({
    required int id,
  String? fullName,
  String? nationality,
  DateTime? dateOfBirth,
  String? phone,
  String? email,
  String? password,
  String? nationalId,
  String? issuePlace,
  DateTime? issueDate,
  DateTime? expiryDate,
  String? city,
  String? state,
  String? area,
  String? street,
  String? buildingNumber,
  String? residenceType,
  String? profession,
  String? jobTitle,
  int? yearsOfExperience,
  String? employerName,
  String? employerAddress,
  String? employerPhone,
  String? employerEmail,
  String? financialActivityType,
  String? sourceOfFunds,
  double? expectedAnnualPremiumAmount,
  bool? isInsuranceBeneficiary,
  bool? hasFirstDegreeRelativeGovJob,
  String? selectPosition,
  String? customerCode,
  }) {
    final body = {
      "id": id,
      "fullName": fullName ?? "",
      "nationality": nationality ?? "",
      "dateOfBirth": (dateOfBirth ?? DateTime.now()).toIso8601String(),
      "phone": phone ?? "",
      "email": email ?? "",
      "password":TLocalStorage().readData("REMEMBER_ME_PASSWORD"),
      "nationalId": nationalId ?? "string",
      "issuePlace": issuePlace ?? "string",
      "issueDate": (issueDate ?? DateTime.now()).toIso8601String(),
      "expiryDate": (expiryDate ?? DateTime.now()).toIso8601String(),
      "city": city ?? "string",
      "state": state ?? "string",
      "area": area ?? "string",
      "street": street ?? "string",
      "buildingNumber": buildingNumber ?? "string",
      "residenceType": residenceType ?? "string",
      "profession": profession ?? "string",
      "jobTitle": jobTitle ?? "string",
      "yearsOfExperience": yearsOfExperience ?? 0,
      "employerName": employerName ?? "string",
      "employerAddress": employerAddress ?? "string",
      "employerPhone": employerPhone ?? "string",
      "employerEmail": employerEmail ?? "string",
      "financialActivityType": financialActivityType ?? "string",
      "sourceOfFunds": sourceOfFunds ?? "string",
      "expectedAnnualPremiumAmount": expectedAnnualPremiumAmount ?? 0,
      "isInsuranceBeneficiary": isInsuranceBeneficiary ?? true,
      "hasFirstDegreeRelativeGovJob": hasFirstDegreeRelativeGovJob ?? true,
      "select_position": selectPosition ?? "string",
      "customerCode": customerCode ?? "string",
    };

    return _handlePutRequest(ApiConstants.updateProfileEndPoint, body);
  }
}
