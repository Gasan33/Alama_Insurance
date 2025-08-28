import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../utils/constants/api_constants.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../../utils/http/http_client.dart';
import '../../../utils/local_storage/storage_utility.dart';

/// Repository class for user-related operations
class AppImagesRepository extends GetxController {
  static AppImagesRepository get instance => Get.find();

  final _token = TLocalStorage().readData("TOKEN");
  // final _customerId = UserLocalDB().getOneField("id");

  /// ---------------------------- API Helpers ----------------------------
  final Map<String, String> _defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<Map<String, dynamic>> _handlePostRequest(
    String endpoint,
    String filePath,

    Map<String, dynamic> body, {
    Map<String, String>? headersOverride,
  }) async {
    try {
      final response = await THttpHelper.uploadImage(
        endpoint,
        body,
        filePath,
        headersOverride ?? _defaultHeaders,
      );
      if (kDebugMode) debugPrint("[$endpoint]\n$response");
      return response?.data;
    } catch (error) {
      THelperFunctions.showAlert(TTexts.errorTitle.tr, error.toString());
      throw Exception('Failed to load data.');
    }
  }

  /// ---------------------------- USER IMAGES API Calls ----------------------------
  Future<Map<String, dynamic>> uploadUserImage({
    required int customerId,
    required int idType,
    required File file,
  }) async {
    final body = {
      "customerId": customerId,
      "IdTypeid": idType,
    };
    final headers = {
      ..._defaultHeaders,
      'Authorization': 'Bearer $_token',
    };

    return _handlePostRequest(
      ApiConstants.uploadUserImageEndPoint,
      file.path,   // ✅ actual path
      body,
      headersOverride: headers,
    );
  }

  Future<Map<String, dynamic>>  fetchUserImages({required int customerId,}) async {
    try {
      final headers = {
        ..._defaultHeaders,
        'Authorization': 'Bearer $_token',
      };
      final response =
      await THttpHelper.get("${ApiConstants.getUserImagesByRequestEndPoint}/$customerId", headers);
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


/// ---------------------------- Insurance IMAGES API Calls ----------------------------

  Future<Map<String, dynamic>> uploadInsuranceImage({
    required int requestId,
    required File file,
  }) async {
    final body = {
      "RequestId": requestId,
    };
    final headers = {
      ..._defaultHeaders,
      'Authorization': 'Bearer $_token',
    };

    return _handlePostRequest(
      ApiConstants.uploadInsuranceImageEndPoint,
      file.path,
      body,
      headersOverride: headers,
    );
  }

  Future<Map<String, dynamic>>  fetchInsuranceImages({required int requestId,}) async {
    try {
      final headers = {
        ..._defaultHeaders,
        'Authorization': 'Bearer $_token',
      };
      final response =
      await THttpHelper.get("${ApiConstants.getInsuranceImagesByRequestIdEndPoint}/$requestId", headers);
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
}
