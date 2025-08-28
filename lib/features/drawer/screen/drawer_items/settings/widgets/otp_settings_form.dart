import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../controllers/settings_controller.dart';

class OtpSettingsForm extends StatelessWidget {
  const OtpSettingsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SettingsController.instance;
    final isDark = THelperFunctions.isDarkMode(context);

    final baseColor = isDark ? TColors.dark : TColors.white;
    final borderColor = isDark ? TColors.darkPrimaryBorderColor : TColors.grey;
    final activeBorderColor = isDark ? TColors.darkPrimaryBorderColor : TColors.primary;

    final defaultPinTheme = controller.defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: baseColor,
        borderRadius: BorderRadius.circular(TSizes.sm),
        border: Border.all(color: borderColor),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: activeBorderColor),
        borderRadius: BorderRadius.circular(TSizes.xs),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: activeBorderColor),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyBorderWith(
      border: Border.all(color: Colors.redAccent),
    );

    return Form(
      key: controller.optFormKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: Pinput(
              length: 6,
              controller: controller.pinController,
              focusNode: controller.focusNode,
              obscureText: true,
              // androidSmsAutofillMethod: AndroidSmsAutofillMethod.smsUserConsentApi,
              // listenForMultipleSmsOnAndroid: true,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: focusedPinTheme,
              submittedPinTheme: submittedPinTheme,
              errorPinTheme: errorPinTheme,
              hapticFeedbackType: HapticFeedbackType.lightImpact,
              separatorBuilder: (index) => const SizedBox(width: TSizes.sm),
              cursor: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 9),
                    width: 22,
                    height: 1,
                    color: activeBorderColor,
                  ),
                ],
              ),
              onCompleted: (pin) {
                controller.enableButton.value = true;
                debugPrint('✅ OTP Completed: $pin');
              },
              onChanged: (value) {
                controller.enableButton.value = false;
                debugPrint('🔄 OTP Changed: $value');
              },
              // Optional clipboard paste handler
              // onClipboardFound: (value) {
              //   controller.pinController.setText(value);
              //   debugPrint('📋 OTP from clipboard: $value');
              // },
              // Optional validator:
              // validator: (value) => value == '123456' ? null : 'Invalid code',
            ),
          ),
        ],
      ),
    );
  }
}
