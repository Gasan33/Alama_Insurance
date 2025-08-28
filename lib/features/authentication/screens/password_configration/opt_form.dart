import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/forget_password/forget_password_controller.dart';

class OtpForm extends StatelessWidget {
  const OtpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());
    final isDark = THelperFunctions.isDarkMode(context);

    final baseColor = isDark ? TColors.dark : TColors.white;
    final borderColor = isDark ? TColors.darkPrimaryBorderColor : TColors.grey;
    final primaryBorder = isDark ? TColors.darkPrimaryBorderColor : TColors.primary;

    final defaultTheme = controller.defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: baseColor,
        borderRadius: BorderRadius.circular(TSizes.sm),
        border: Border.all(color: borderColor),
      ),
    );

    final focusedTheme = defaultTheme.copyWith(
      decoration: defaultTheme.decoration!.copyWith(
        border: Border.all(color: primaryBorder),
        borderRadius: BorderRadius.circular(TSizes.xs),
      ),
    );

    final submittedTheme = defaultTheme.copyWith(
      decoration: defaultTheme.decoration!.copyWith(
        border: Border.all(color: primaryBorder),
      ),
    );

    final errorTheme = defaultTheme.copyBorderWith(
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
              // androidSmsAutofillMethod: AndroidSmsAutofillMethod.smsUserConsentApi,
              // listenForMultipleSmsOnAndroid: true,
              defaultPinTheme: defaultTheme,
              focusedPinTheme: focusedTheme,
              submittedPinTheme: submittedTheme,
              errorPinTheme: errorTheme,
              obscureText: true,
              hapticFeedbackType: HapticFeedbackType.lightImpact,
              cursor: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 9),
                    width: 22,
                    height: 1,
                    color: primaryBorder,
                  ),
                ],
              ),
              separatorBuilder: (index) => const SizedBox(width: TSizes.sm),
              onCompleted: (pin) {
                controller.enableButton.value = true;
                debugPrint('✅ OTP Completed: $pin');
              },
              onChanged: (value) {
                controller.enableButton.value = false;
                debugPrint('🔄 OTP Changed: $value');
              },
            ),
          ),
        ],
      ),
    );
  }
}
