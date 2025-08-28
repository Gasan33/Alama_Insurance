import 'package:dotted_border/dotted_border.dart';
import '../../../data/services/exporter.dart';

class DottedCircleBorderIcon extends StatelessWidget {
  const DottedCircleBorderIcon({
    super.key,
    required this.icon,
    this.backgroundColor,
    this.padding = TSizes.lg,
    this.borderColor,
    this.iconColor,
    this.iconSize = TSizes.iconMd,
    this.size = 56,
  });

  final String icon;
  final Color? backgroundColor, borderColor,iconColor;
  final double padding, iconSize, size;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return DottedBorder(
      options: CircularDottedBorderOptions(
        color: borderColor ??
            (dark ? TColors.lightPrimaryBorderColor : TColors.primary),
        dashPattern: const [2, 2],
        strokeWidth: 1,
        padding: EdgeInsets.zero

      ),
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? (dark ? TColors.dark : TColors.white),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            height: iconSize,
            width: iconSize,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              iconColor?? (dark ? TColors.darkIconColor : TColors.primary),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
