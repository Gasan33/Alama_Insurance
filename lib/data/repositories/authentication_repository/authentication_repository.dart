import 'dart:async';
import 'package:alama/features/authentication/screens/login/login_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import '../../../features/authentication/screens/onBoarding/onBoarding_settings_screen/on_boarding_app_settings_screen.dart';
import '../../../features/authentication/screens/onBoarding/onboarding_screens/onboarding.dart';
import '../../../utils/constants/api_constants.dart';
import '../../../utils/http/http_client.dart';
import '../../../utils/local_storage/storage_utility.dart';
import '../../services/exporter.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  final RxBool removeSplash = false.obs;
  final TLocalStorage storage = TLocalStorage();
  final RxInt themeSelect = 0.obs;
  final RxString themeSelectText = "Light".obs;
  static final RxString selectedAppLanguage = "${TTexts.english.tr} - ENG".obs;
  static final RxString selectedAppCurrency = "${TTexts.aed.tr} - ${TTexts.aed.tr}".obs;

  @override
  void onReady() {
    super.onReady();
    _initializeAppSettings();
    Timer(const Duration(seconds: 3), () {
      removeSplash.value = true;
      screenRedirect();
    });
  }

  /// ---------------------------- Initialization ----------------------------
  void _initializeAppSettings() {
    final lang = storage.readData("SELECTED_LANGUAGE");
    selectedAppLanguage.value =
    lang == "AR" ? "${TTexts.arabic.tr} - AR" : "${TTexts.english.tr} - ENG";
    Get.updateLocale(lang == "AR" ? arabic : english);

    final darkTheme = storage.readData("DARK_THEME_MODE");
    if (darkTheme != null) {
      themeSelect.value = darkTheme ? 1 : 0;
      themeSelectText.value = darkTheme ? "Dark Mode" : "Light Mode";
      Get.changeThemeMode(darkTheme ? ThemeMode.dark : ThemeMode.light);
    } else {
      Get.changeThemeMode(ThemeMode.system);
    }
  }

  /// ---------------------------- Navigation Logic ----------------------------
  Future<void> screenRedirect() async {
    GetStorage().writeIfNull("isOnBoardingAppSettingsScreenFirstTime", true);
    GetStorage().writeIfNull("isOnBoardingScreenFirstTime", true);

    if (kDebugMode) {
      debugPrint("Redirecting to appropriate screen...");
    }
    if (storage.readData("isOnBoardingAppSettingsScreenFirstTime") == true) {
      Get.to(() => const OnBoardingAppSettingsScreen());
    } else if (storage.readData("isOnBoardingScreenFirstTime") == true) {
      Get.to(() => const OnBoardingScreen());
    } else {
      Get.to(() => const LoginScreen());
    }
    update();
  }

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

  /// ---------------------------- Auth API Calls ----------------------------

  Future<Map<String, dynamic>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    final body = {'username': email, 'password': password};
    return _handlePostRequest(ApiConstants.loginEndPoint, body);
  }

  Future<Map<String, dynamic>> registerWithEmailAndPassword({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String dateOfBirth,
    required String phone,
    String? nationality,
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
      'fullName': "$firstName $lastName",
      'email': email,
      'phone': phone,
      'password': password,
      'dateOfBirth': dateOfBirth,
      'nationality': nationality,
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
    return _handlePostRequest(ApiConstants.registerEndPoint, body);
  }

  Future<Map<String, dynamic>> forgetPassword({required String email}) {
    return _handlePostRequest(
      ApiConstants.forgetPasswordEndPoint,
      {'email': email},
    );
  }

  Future<Map<String, dynamic>> resetPassword({
    required String token,
    required String newPassword,
  }) {
    final headers = {
      ..._defaultHeaders,
      'Authorization': 'Bearer $token',
    };
    return _handlePostRequest(
      ApiConstants.resetPasswordTokenEndPoint,
      {'token': token, 'newPassword': newPassword},
      headersOverride: headers,
    );
  }

  Future<Map<String, dynamic>> oTPVerification({
    required int customerId,
    required String otpCode,
  }) {
    return _handlePostRequest(
      ApiConstants.verifyOtpCodeEndPoint,
      {'customerId': customerId, 'otpCode': otpCode},
    );
  }

  Future<Map<String, dynamic>> resetPasswordOTPVerification({
    required String email,
    required String otpCode,
  }) {
    return _handlePostRequest(
      ApiConstants.verifyResetPasswordOtpCodeEndPoint,
      {'email': email, 'otpCode': otpCode},
    );
  }

  Future<Map<String, dynamic>> resendOTPCode({required int customerId}) {
    return _handlePostRequest(
      ApiConstants.resendOtpCodeEndPoint,
      {'customerId': customerId},
    );
  }

  Future<Map<String, dynamic>> sendEmailVerificationOTPCodeToEmail(
      int sessionUserId,
      ) {
    return _handlePostRequest(
      ApiConstants.resendOtpCodeEndPoint,
      {'session_user_id': sessionUserId},
    );
  }

  /// ---------------------------- Logout ----------------------------
  Future<Map<String, dynamic>> logout() async {
    try {
      final headers = {
        ..._defaultHeaders,
        'Authorization': 'Bearer ${storage.readData("TOKEN")}',
      };
      final response = await THttpHelper.get(ApiConstants.logoutEndPoint, headers);
      if (kDebugMode) debugPrint("[Logout]\n$response");
      return response;
    } catch (error) {
      Get.back();
      THelperFunctions.showAlert("Error", error.toString());
      throw Exception('Logout failed.');
    }
  }
}
