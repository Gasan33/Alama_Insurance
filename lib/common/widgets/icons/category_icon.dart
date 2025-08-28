import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../custom_shapes/containers/circular_container.dart';
import 'dotted_circle_border_icon.dart';

class CategoryIconButton extends StatelessWidget {
  const CategoryIconButton({
    super.key,
    required this.category,
    required this.index,
    required this.selectedIndex,
    this.onPressed,
    this.spaceBetweenIconAndText = TSizes.sm,
    this.textStyle,
    required this.icon,
    this.isMultiple = true,  this.selectedItems, this.selected=false,  this.iconSize=TSizes.iconMd,  this.dottedCircleBorderHeight=56,
  });

  final String category, icon;
  final int index, selectedIndex;
  final double spaceBetweenIconAndText,iconSize,dottedCircleBorderHeight;
  final VoidCallback? onPressed;
  final TextStyle? textStyle;
  final bool isMultiple,selected;
  final List<int>? selectedItems;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
        onTap: onPressed,
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                DottedCircleBorderIcon(
                  icon: icon,
                  padding: 0,
                  iconSize: iconSize,
                  size: dottedCircleBorderHeight,
                  borderColor: selectedIndex == index?TColors.primary:TColors.grey,
                  iconColor: selectedIndex == index?TColors.primary:TColors.grey,
                ),
                SizedBox(
                  height: spaceBetweenIconAndText,
                ),
                SizedBox(
                  width: 64,
                  child: Text(
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    category,
                    style: textStyle ?? Theme.of(context).textTheme.labelSmall,
                  ),
                )
              ],
            ),
            isMultiple
                ? selected? PositionedDirectional(
                    end: 1,
                    child: TCircularContainer(
                      height: TSizes.md,
                      width: TSizes.md,
                      backgroundColor: TColors.primary,
                      radius: 100,
                      child: Icon(
                        Icons.done,
                        size: TSizes.iconXs,
                        color: dark ? TColors.darkFontColor : TColors.white,
                      ),
                    )):const SizedBox()
                : selectedIndex == index
                    ? PositionedDirectional(
                        end: 1,
                        child: TCircularContainer(
                          height: TSizes.md,
                          width: TSizes.md,
                          backgroundColor: TColors.primary,
                          radius: 100,
                          child: Icon(
                            Icons.done,
                            size: TSizes.iconXs,
                            color: dark ? TColors.darkFontColor : TColors.white,
                          ),
                        ))
                    : const SizedBox(),
          ],
        ));
  }
}
