import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../../data/repositories/authentication_repository/authentication_repository.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/general_popups/loaders.dart';
import '../../screens/password_configration/change_password.dart';
import '../../screens/password_configration/confirmation_code.dart';
import '../../screens/password_configration/success_password_change_screen.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  // UI Observables
  final enableButton = false.obs;
  final buttonLoading = false.obs;
  final hideNewPassword = true.obs;
  final hideConfirmPassword = true.obs;
  final start = 60.obs;

  // Controllers
  final email = TextEditingController();
  final pinController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Form Keys
  final forgetPasswordFormKey = GlobalKey<FormState>();
  final changePasswordFormKey = GlobalKey<FormState>();
  final optFormKey = GlobalKey<FormState>();

  // Focus
  final focusNode = FocusNode();

  // Timer
  Timer? _timer;

  // Get Theme-dependent values safely
  bool get isDarkMode => THelperFunctions.isDarkMode(Get.context!);
  Color get borderColor => isDarkMode ? TColors.darkPrimaryBorderColor : TColors.grey;
  Color get focusedBorderColor => isDarkMode ? TColors.darkPrimaryBorderColor : TColors.primary;

  PinTheme get defaultPinTheme => PinTheme(
    width: TSizes.pinSize,
    height: TSizes.pinSize,
    textStyle: Theme.of(Get.context!).textTheme.headlineMedium,
    decoration: BoxDecoration(
      color: isDarkMode ? TColors.dark : TColors.white,
      borderRadius: BorderRadius.circular(TSizes.sm),
      border: Border.all(color: borderColor),
    ),
  );

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Step 1: Request reset email
  Future<void> forgetPassword({required String email}) async {
    if (!await _validateForm(forgetPasswordFormKey)) return;

    try {
      buttonLoading.value = true;
      final response = await AuthenticationRepository.instance.forgetPassword(email: email);
      buttonLoading.value = false;

      if (response['code'] == 200) {
        TLoaders.successSnackBar(
          title: TTexts.confirmationCodeSent.tr,
          message: TTexts.confirmationCodeSentToEmail.tr,
        );
        Get.to(() => ConfirmationCodeScreen(email: email));
      } else {
        _showError(response['message']);
      }
    } catch (e) {
      _handleException(e);
    }
  }

  /// Step 2: Confirm OTP code
  Future<void> confirmOTPCode({required String email, required String otpCode}) async {
    if (!await _validateForm(optFormKey)) return;

    try {
      buttonLoading.value = true;
      final response = await AuthenticationRepository.instance.resetPasswordOTPVerification(
        email: email,
        otpCode: otpCode,
      );
      buttonLoading.value = false;

      if (response['code'] == 200) {
        Get.to(() => ResetPasswordScreen(token: response["data"]['token']));
      } else {
        _showError(response['message']);
      }
    } catch (e) {
      _handleException(e);
    }
  }

  /// Step 3: Change the password
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    if (!await _validateForm(changePasswordFormKey)) return;

    try {
      buttonLoading.value = true;
      final response = await AuthenticationRepository.instance.resetPassword(
        token: token,
        newPassword: newPassword,
      );
      buttonLoading.value = false;

      if (response['code'] == 200) {
        TLoaders.successSnackBar(
          title: TTexts.successfulTitle.tr,
          message: TTexts.passwordChangedSuccessfully.tr,
        );
        Get.to(() => SuccessPasswordChangeScreen());
      } else {
        _showError(response['message']);
      }
    } catch (e) {
      _handleException(e);
    }
  }

  /// Countdown Timer for OTP Resend
  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer?.cancel(); // clear any existing timer
    _timer = Timer.periodic(oneSec, (timer) {
      if (start.value == 0) {
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  /// Common Methods
  Future<bool> _validateForm(GlobalKey<FormState> formKey) async {
    if (!await NetworkManager.instance.isConnected()) {
      THelperFunctions.showAlert(TTexts.errorTitle.tr, TTexts.noInternetConnect.tr);
      return false;
    }

    if (!formKey.currentState!.validate()) {
      return false;
    }

    return true;
  }

  void _showError(String message) {
    THelperFunctions.showAlert(TTexts.errorTitle.tr, message);
  }

  void _handleException(Object e) {
    buttonLoading.value = false;
    TLoaders.errorSnackBar(
      title: TTexts.errorTitle.tr,
      message: e.toString(),
    );
  }
}
