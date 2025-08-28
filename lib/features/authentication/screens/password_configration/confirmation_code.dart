import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/buttons/primary_button.dart';
import '../../../../common/widgets/login_sing_up_widgets/login_signup_header.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/forget_password/forget_password_controller.dart';
import 'opt_form.dart';

class ConfirmationCodeScreen extends StatelessWidget {
  const ConfirmationCodeScreen({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    final controller = ForgetPasswordController.instance;
    final dark = THelperFunctions.isDarkMode(context);
    final theme = Theme.of(context);

    controller.startTimer();

    return Scaffold(

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.spaceBtwSections * 2),

            /// Header logo & titles
            LoginSignUpHeader(
              title: TTexts.checkYourEmailTitle.tr,
            ),

            const SizedBox(height: TSizes.spaceBtwItems),

            /// Subtitle with dynamic email
            Text(
              '${TTexts.checkYourEmailSubTitle.tr} $email',
              style: theme.textTheme.bodyLarge,
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            /// OTP Input Form
            const OtpForm(),

            const SizedBox(height: TSizes.spaceBtwSections),

            /// Submit Button with dynamic enable state
            Obx(() => PrimaryButton(
              loading: controller.buttonLoading,
              title: TTexts.verify.tr,
              buttonBackgroundColor: controller.enableButton.value
                  ? null
                  : TColors.grey,
              onPressed:controller.enableButton.value?()=> controller.confirmOTPCode(email: email, otpCode: controller.pinController.text.trim()): null,
              // onPressed: controller.enableButton.value
              //     ? controller.confirmOTPCode
              //     : null,
            )),

            const SizedBox(height: TSizes.spaceBtwSections),

            /// Countdown Timer Text
            Obx(() => controller.start.value != 0
                ? Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: TTexts.doNotReceiveCode.tr,
                    style: theme.textTheme.titleSmall,
                  ),
                  TextSpan(
                    text: ' ${controller.start.value} ',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: dark ? TColors.white : TColors.primary,
                    ),
                  ),
                  TextSpan(
                    text: TTexts.second.tr,
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
            )
                : const SizedBox()),

            const SizedBox(height: TSizes.spaceBtwItems),

            /// Resend Button
            Obx(() => Center(
              child: TextButton(
                onPressed: controller.start.value == 0
                    ? () {} //controller.sendOTPEmail(email)
                    : null,
                child: Text(
                  TTexts.resendCodeNow.tr,
                  style: theme.textTheme.bodyLarge!.copyWith(
                    color: controller.start.value != 0
                        ? TColors.grey
                        : dark
                        ? TColors.darkFontColor
                        : TColors.primary,
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
