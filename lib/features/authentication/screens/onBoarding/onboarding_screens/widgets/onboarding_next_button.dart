import 'package:alama/data/services/exporter.dart';
import '../../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //final dark=THelperFunctions.isDarkMode(context);
    return PositionedDirectional(
      bottom: TSizes.defaultSpace,
      end: TSizes.defaultSpace,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,),
        onPressed: () => OnBoardingController.instance.nextPage(),
        child: Text(
          TTexts.next.tr,
          style: Theme.of(context).textTheme.bodyMedium!.apply(color: TColors.primary),
        ),
      ),
    );
  }
}
