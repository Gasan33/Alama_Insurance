import 'package:animate_do/animate_do.dart';
import '../../../../../common/widgets/icons/dotted_circle_border_icon.dart';
import '../../../common/widgets/buttons/primary_button.dart';
import '../../../common/widgets/custom_shapes/containers/onboarding_background_container.dart';
import '../../../data/services/exporter.dart';

class PrimaryPopupContainer extends StatelessWidget {
  const PrimaryPopupContainer({
    super.key,
    required this.headIcon,
    required this.title,
    required this.subTitle,
    required this.buttonText,
    this.onPressed,
    this.child,
    this.showButton = true,
    this.showCancelButton = true,
    this.subTitleTextStyle,
    this.loading,
    this.animation = 3, this.buttonBackgroundColor,
  });

  final String headIcon, title, subTitle, buttonText;
  final VoidCallback? onPressed;
  final Widget? child;
  final bool showButton;
  final bool showCancelButton;
  final TextStyle? subTitleTextStyle;
  final Rx<bool>? loading;
  final int animation;
  final Color? buttonBackgroundColor;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _buildAnimatedContainer(context, dark),
    );
  }

  Widget _buildAnimatedContainer(BuildContext context, bool dark) {
    final bodyWidget = _buildBody(context, dark);

    switch (animation) {
      case 0:
        return FadeIn(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 1:
        return FadeOut(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 2:
        return BounceInDown(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 3:
        return ElasticIn(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 4:
        return SlideInDown(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 5:
        return FlipInX(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 6:
        return ZoomIn(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 7:
        return JelloIn(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 8:
        return Dance(duration: const Duration(milliseconds: 500), child: bodyWidget);
      case 9:
        return SpinPerfect(duration: const Duration(milliseconds: 500), child: bodyWidget);
      default:
        return BounceInUp(duration: const Duration(milliseconds: 500), child: bodyWidget);
    }
  }

  Widget _buildBody(BuildContext context, bool dark) {
    return Center(
      child: TRoundedContainer(
        constraints: BoxConstraints(
          maxHeight: TDeviceUtils.getScreenHeight() * 0.84,
          minHeight: 56,
        ),
        margin: const EdgeInsets.symmetric(
          vertical: TSizes.appBarHeight,
          horizontal: TSizes.md,
        ),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top banner with icon
              SizedBox(
                height: TDeviceUtils.getScreenHeight() * 0.25,
                child: Stack(
                  children: [
                    OnBoardingBackgroundContainer(
                      radius: TSizes.md,
                      height: TDeviceUtils.getScreenHeight() * 0.20,
                      child: const SizedBox(),
                    ),
                    Align(
                      alignment: AlignmentDirectional.bottomCenter,
                      child: DottedCircleBorderIcon(
                        icon: headIcon,
                        iconSize: TSizes.pinSize,
                        size: 120,
                        padding: TSizes.lg,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: TSizes.defaultSpace),

              // Title and subtitle
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: TSizes.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: TSizes.spaceBtwSections),
                child: Text(
                  subTitle,
                  textAlign: TextAlign.center,
                  style: subTitleTextStyle ??
                      Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .apply(color: dark ? TColors.darkFontColor : TColors.darkGrey),
                ),
              ),

              // Custom content (optional)
              if (child != null) child!,

              // Buttons
              if (showButton)
                Padding(
                  padding: const EdgeInsets.all(TSizes.md),
                  child: PrimaryButton(
                    onPressed: onPressed,
                    title: buttonText,
                    loading: loading ?? false.obs,
                    buttonBackgroundColor: buttonBackgroundColor ?? TColors.primary,
                  ),
                ),

              // Cancel button (optional)
              if (showButton && showCancelButton)
                TextButton(
                  onPressed: () => Get.back(),
                  child: Text(
                    TTexts.cancelLabel.tr,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
