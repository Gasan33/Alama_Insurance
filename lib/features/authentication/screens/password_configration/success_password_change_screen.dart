import 'package:alama/features/authentication/screens/login/login_screen.dart';
import '../../../../common/widgets/buttons/primary_button.dart';
import '../../../../data/services/exporter.dart';
import '../../../../utils/constants/icons_strings.dart';

class SuccessPasswordChangeScreen extends StatelessWidget {
  const SuccessPasswordChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// Icon
                SvgPicture.asset(
                  TIcons.starShape2,
                  height: 120,
                  width: 120,
                ),
                const SizedBox(height: TSizes.spaceBtwSections),

                /// Title
                Text(
                  TTexts.passwordChangedTitle.tr,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: TColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwItems),

                /// Subtitle
                Text(
                  TTexts.passwordChangedSubTitle.tr,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? TColors.darkFontColor : TColors.fontColor,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwSections),

                /// Back to Login Button
                PrimaryButton(
                  title: TTexts.backToLogin.tr,
                  buttonBackgroundColor: TColors.primary,
                  loading: false.obs,
                  onPressed: () => Get.offAll(() => const LoginScreen()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
