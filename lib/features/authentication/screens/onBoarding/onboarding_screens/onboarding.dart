import '../../../../../common/widgets/custom_shapes/containers/onboarding_background_container.dart';
import '../../../../../data/services/exporter.dart';
import '../../../controllers/onboarding/onboarding_controller.dart';
import 'widgets/onboarding_dot_navigation.dart';
import 'widgets/onboarding_next_button.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/onboarding_skip.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      backgroundColor: TColors.primary,
      body: Stack(
        children: [
          const OnBoardingBackgroundContainer(
            child: SizedBox(),
          ),

          /// Horizontal Scrollable Pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image:  TImage.onboardingImage1,
                title: TTexts.onBoardingTitle1.tr,
                subTitle: TTexts.onBoardingSubTitle1.tr,
                onBoardingDescription: TTexts.onBoardingDescription1.tr,
              ),
              OnBoardingPage(
                image:  TImage.onboardingImage2,
                title: TTexts.onBoardingTitle2.tr,
                subTitle: TTexts.onBoardingSubTitle2.tr,
                onBoardingDescription: TTexts.onBoardingDescription2.tr,
              ),
              OnBoardingPage(
                image:  TImage.onboardingImage3,
                title: TTexts.onBoardingTitle3.tr,
                subTitle: TTexts.onBoardingSubTitle3.tr,
                onBoardingDescription: TTexts.onBoardingDescription3.tr,
              ),
            ],
          ),

          /// Skip Button
          const OnBoardingSkip(),

          /// Dot Navigation SmoothPageIndicator
          const OnBoardingDotNavigation(),

          /// Circular Button
          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
