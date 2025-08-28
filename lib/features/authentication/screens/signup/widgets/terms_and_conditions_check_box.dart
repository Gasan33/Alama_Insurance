import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../login/widgets/privacy_policy.dart';
import '../../login/widgets/terms_of_services.dart';

class TTermsAndConditionCheckBox extends StatelessWidget {
  const TTermsAndConditionCheckBox({
    super.key,
    required this.onTap,
    required this.value,
    required this.onChanged,
  });

  final VoidCallback? onTap;
  final RxBool value;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    final textStyle = Theme.of(context).textTheme.bodyMedium!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Checkbox
        Obx(() => GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: SizedBox(
              width: TSizes.md,
              height: TSizes.md,
              child: Checkbox(
                shape: const CircleBorder(),
                side: const BorderSide(width: 0.5),
                value: value.value,
                onChanged: onChanged,
              ),
            ),
          ),
        )),

        const SizedBox(width: TSizes.sm),

        /// RichText for Terms & Privacy
        Expanded(
          child: RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
              style: textStyle,
              children: [
                TextSpan(text: '${TTexts.iAgreeTo.tr} '),
                TextSpan(
                  text: TTexts.termsOfUse.tr,
                  style: textStyle.copyWith(
                    color: dark ? TColors.darkFontColor : TColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => Get.to(() => const TermsOfServicesScreen()),
                ),
                TextSpan(text: ' ${TTexts.and.tr} '),
                TextSpan(
                  text: TTexts.privacyPolicy.tr,
                  style: textStyle.copyWith(
                    color: dark ? TColors.darkFontColor : TColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => Get.to(() => const PrivacyPolicyScreen()),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
