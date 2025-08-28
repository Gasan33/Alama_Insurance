import 'package:dotted_border/dotted_border.dart';
import '../../../data/services/exporter.dart';

class DottedRoundedBorderIcon extends StatelessWidget {
  const DottedRoundedBorderIcon({
    super.key,
    required this.icon,
    this.backgroundColor,
    this.padding = TSizes.lg,
    this.borderColor,
    this.iconSize = TSizes.iconMd,
    this.size = 56,
    this.radius = TSizes.sm,
  });

  final String icon;
  final Color? backgroundColor, borderColor;
  final double padding, iconSize, size, radius;


  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        color:
            borderColor ??
            (dark ? TColors.lightPrimaryBorderColor : TColors.primary),
        dashPattern: const [2, 2],
        strokeWidth: 1,
        padding: EdgeInsets.zero,
        radius: Radius.circular(radius),
      ),
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? (dark ? TColors.dark : TColors.white),
          borderRadius: BorderRadius.all(Radius.circular(radius))
          // shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            height: iconSize,
            width: iconSize,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              dark ? TColors.darkIconColor : TColors.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
