import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class CustomRadioButton extends StatelessWidget {
  const CustomRadioButton({
    super.key,
    required this.text,
    required this.index,
    required this.selectedIndex,
    this.onPressed,
    this.spaceBetweenRadioAndText = TSizes.md,
    this.textStyle,
  });

  final String text;
  final int index;
  final int selectedIndex;
  final double spaceBetweenRadioAndText;
  final VoidCallback? onPressed;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final isSelected = selectedIndex == index;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight:120,
        maxWidth: 56,
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(100),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? TColors.darkerGrey : TColors.grey,
                ),
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: TSizes.md,
                width: TSizes.md,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isSelected
                      ? const RadialGradient(colors: [TColors.secondary, TColors.primary])
                      : null,
                  color: isSelected ? TColors.white : TColors.softGrey,
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 14, color: TColors.white)
                    : const SizedBox.shrink(),
              ),
            ),
            SizedBox(width: spaceBetweenRadioAndText),
            Expanded(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textStyle ??
                    Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: isDark ? TColors.darkFontColor : TColors.primary,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
