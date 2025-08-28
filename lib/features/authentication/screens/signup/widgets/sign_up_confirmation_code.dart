import 'package:alama/features/authentication/screens/signup/widgets/sign_up_opt_form.dart';

import '../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../common/widgets/login_sing_up_widgets/login_signup_header.dart';
import '../../../../../data/services/exporter.dart';
import '../../../controllers/signup/signup_controller.dart';


class SignUpConfirmationCode extends StatelessWidget {
  const SignUpConfirmationCode({super.key, required this.email, required this.id});

  final String email;
  final int id;

  @override
  Widget build(BuildContext context) {
    final controller = SignUpController.instance;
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
            const SignUpOptForm(),

            const SizedBox(height: TSizes.spaceBtwSections),

            /// Submit Button with dynamic enable state
            Obx(() => PrimaryButton(
              loading: controller.buttonLoading,
              title: TTexts.verify.tr,
              buttonBackgroundColor: controller.enableButton.value
                  ? null
                  : TColors.grey,
              onPressed:controller.enableButton.value? ()=>controller.confirmOTPCode(customerId: id,otpCode: controller.pinController.text.trim()):null),
            ),
            //   // onPressed: controller.enableButton.value
            //   //     ? controller.confirmOTPCode
            //   //     : null,
            // ),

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
                    ? () => controller.resendOTPCode(customerId: id)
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
