import 'package:alama/data/services/exporter.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Get.locale?.languageCode == 'ar';
    return PositionedDirectional(
      top: TDeviceUtils.getAppBarHeight() * 0.7,
      child: TextButton(
        onPressed: () => OnBoardingController.instance.skipPage(),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              TTexts.skip.tr,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.apply(color: TColors.primary),
            ),
            SizedBox(width: TSizes.xs),
            SizedBox(
              height: TSizes.iconXs,
              width: TSizes.iconXs,
              child: SvgPicture.asset(
                isArabic ? TIcons.rightArrowIcon : TIcons.leftArrowIcon,
                fit: BoxFit.contain,
                colorFilter: ColorFilter.mode(TColors.primary, BlendMode.srcIn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
