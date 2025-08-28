import '../../../../../../data/services/exporter.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.onBoardingDescription,
  });

  final String image, title, subTitle, onBoardingDescription;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = TDeviceUtils.getScreenWidth(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth * 0.15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [


          Column(
            children: [
              /// Title
              Text(
                title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: TColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),

              /// Subtitle
              Text(
                subTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: TColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),

          /// Image
          Image.asset(
            image,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: TSizes.spaceBtwSections),

          /// Description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: TSizes.xl),
            child: Text(
              onBoardingDescription,
              style: theme.textTheme.bodyLarge?.copyWith(
                color:TColors.white,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: TDeviceUtils.getAppBarHeight()),
        ],
      ),
    );
  }
}
