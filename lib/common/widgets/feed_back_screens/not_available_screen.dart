import 'package:alama/common/widgets/buttons/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

class NotAvailableScreen extends StatelessWidget {
  const NotAvailableScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
     this.onPressed,
    this.showButton = true,
  });

  final String image, title, subTitle;
  final VoidCallback? onPressed;
  final bool showButton;

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: EdgeInsetsDirectional.all(TSizes.defaultSpace),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Image
            Image.asset(image, width: THelperFunctions.screenWidth() * 0.6),
            const SizedBox(height: TSizes.spaceBtwSections),

            /// Title & SubTitle
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            Text(
              subTitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            /// Buttons
            showButton
                ? PrimaryButton(
                    loading: false.obs,
                    width: double.infinity,
                    title: TTexts.sContinue.tr,
                    onPressed: onPressed,
                  )
                : SizedBox(),
          ],
        ),

    );
  }
}
