import 'dart:async';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../../data/repositories/authentication_repository/authentication_repository.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/popups/general_popups/full_screen_loader.dart';
import '../../../../utils/popups/general_popups/loaders.dart';
import '../../screens/signup/widgets/sign_up_confirmation_code.dart';

class SignUpController extends GetxController {
  static SignUpController get instance => Get.find();

  /// Reactive Variables
  final enableButton = false.obs;
  final buttonLoading = false.obs;
  final hidePassword = true.obs;
  final hideRePassword = true.obs;
  final privacyPolicy = false.obs;
  final start = 60.obs;

  /// Form Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final rePasswordController = TextEditingController();
  final pinController = TextEditingController();
  final Rx<CountryCode?> countryCode = Rx<CountryCode?>(null);
  /// Keys and Focus
  final signupFormKey = GlobalKey<FormState>();
  final optFormKey = GlobalKey<FormState>();
  final focusNode = FocusNode();

  /// Timer
  Timer? _timer;

  /// Computed Theme Values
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
    focusNode.dispose();
    for (var controller in [
      firstNameController,
      lastNameController,
      emailController,
      dateOfBirthController,
      phoneController,
      passwordController,
      rePasswordController,
      pinController,
    ]) {
      controller.dispose();
    }

    super.dispose();
  }

  /// Register New User
  Future<void> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String confirmPassword,
    required String dateOfBirth,
    required String phone,
    String? nationality,
  }) async {
    if (!await THelperFunctions.validateForm(signupFormKey)) return;

    if (!privacyPolicy.value) {
      TLoaders.warningSnackBar(
        title: TTexts.acceptPrivacyPolicy.tr,
        message: TTexts.acceptPrivacyPolicyMessage.tr,
      );
      return;
    }

    try {
      TFullScreenLoader.openLoadingDialog(TTexts.processingLabel.tr, TImage.loader);

      final response = await AuthenticationRepository.instance.registerWithEmailAndPassword(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: confirmPassword,
        dateOfBirth: dateOfBirth,
        phone: phone,
        nationality: nationality,
      );

      TFullScreenLoader.stopLoading();

      if (response['code'] == 200) {
        Get.to(() => SignUpConfirmationCode(
          email: email,
          id: response["data"]['id'],
        ));
      } else {
        THelperFunctions.showError(response['message']);
      }
    } catch (e) {
      THelperFunctions.handleException(e);
    }
  }

  /// Resend OTP
  Future<void> resendOTPCode({required int customerId}) async {
    if (!await THelperFunctions.checkInternet()) return;

    try {
      buttonLoading.value = true;

      final response = await AuthenticationRepository.instance.resendOTPCode(customerId: customerId);

      buttonLoading.value = false;

      if (response['code'] == 200) {
        TLoaders.successSnackBar(
          title: TTexts.confirmationCodeSent.tr,
          message: TTexts.confirmationCodeSentToEmail.tr,
        );
      } else {
        THelperFunctions.showError(response['message']);
      }
    } catch (e) {
      buttonLoading.value = false;
      THelperFunctions.handleException(e);
    }
  }

  /// Confirm OTP Code
  Future<void> confirmOTPCode({
    required int customerId,
    required String otpCode,
  }) async {
    if (!await THelperFunctions.validateForm(optFormKey)) return;

    try {
      buttonLoading.value = true;

      final response = await AuthenticationRepository.instance.oTPVerification(
        customerId: customerId,
        otpCode: otpCode,
      );

      buttonLoading.value = false;

      if (response['code'] == 200) {
        Get.offAll(() => const NavigationMenu());
      } else {
        THelperFunctions.showError(response['message']);
      }
    } catch (e) {
      buttonLoading.value = false;
      THelperFunctions.handleException(e);
    }
  }

  /// OTP Countdown
  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer?.cancel();
    _timer = Timer.periodic(oneSec, (timer) {
      if (start.value == 0) {
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  /// --- Private Helpers ---


}
