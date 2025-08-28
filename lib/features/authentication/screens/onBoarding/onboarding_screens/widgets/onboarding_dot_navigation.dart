import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    return Padding(
      padding: EdgeInsets.only(
          bottom: TSizes.defaultSpace*2 ),
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: SmoothPageIndicator(
          effect: ExpandingDotsEffect(
            activeDotColor: TColors.white,
            dotColor: TColors.white.withAlpha((0.5*255).round()),
            dotHeight: 8,
            dotWidth: 8,
          ),
          controller: controller.pageController,
          onDotClicked: controller.dotNavigationClick,
          count: 3,
        ),
      ),
    );
  }
}
