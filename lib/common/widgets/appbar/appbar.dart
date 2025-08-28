import 'package:alama/data/services/exporter.dart';
import '../../../utils/constants/icons_strings.dart';
import '../icons/circular_icon.dart';

class TAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TAppBar({
    super.key,
    this.title,
    this.showBackArrow = true,
    this.leadingIcon,
    this.actions,
    this.leadingOnPressed,
    this.onBackPressed,
  });

  final Widget? title;
  final bool showBackArrow;
  final String? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed, leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    final isArabic = Get.locale?.languageCode == 'ar';
    return AppBar(
      automaticallyImplyLeading: false,
      titleTextStyle: Theme.of(context).textTheme.headlineSmall,
      leading: showBackArrow
          ? GestureDetector(
              onTap: onBackPressed ?? () => Get.back(),
              child: Padding(
                padding: const EdgeInsetsGeometry.directional(
                  start: TSizes.defaultSpace,
                ),
                child: SvgPicture.asset(
                  isArabic ? TIcons.rightBackArrowIcon : TIcons.backArrowIcon,
                  colorFilter: ColorFilter.mode(
                    dark ? TColors.darkFontColor : TColors.dark,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            )
          : leadingIcon != null
          ? Padding(
              padding: const EdgeInsets.all(TSizes.sm),
              child: TCircularIcon(
                padding: TSizes.sm,
                onPressed: leadingOnPressed ?? () => Get.back(),
                icon: leadingIcon!,
              ),
            )
          : null,
      title: title,
      actions:
          actions ??
          [
            Padding(
              padding: const EdgeInsetsGeometry.directional(
                end: TSizes.defaultSpace,
              ),
              child: SvgPicture.asset(
                TIcons.starShape3,
                height: 32,
                colorFilter: ColorFilter.mode(
                  dark ? TColors.darkFontColor : TColors.dark,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}
