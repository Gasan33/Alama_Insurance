import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class ListLayout extends StatelessWidget {
  const ListLayout({
    super.key,
    required this.itemBuilder,
    this.padding,
    required this.itemCount,
    this.separatorHeight = 0,
    this.separatorWidth = 0,
    this.scrollDirection = Axis.vertical,
    this.physics,
    this.showDivider = false,
  });

  final Widget? Function(BuildContext, int) itemBuilder;
  final EdgeInsetsGeometry? padding;
  final int itemCount;
  final bool showDivider;
  final double separatorHeight, separatorWidth;
  final Axis scrollDirection;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxHeight: double.infinity,
        minHeight: 56.0,
      ),
      child: ListView.separated(
        itemCount: itemCount,
        shrinkWrap: true,
        physics: physics ?? const NeverScrollableScrollPhysics(),
        padding: padding,
        scrollDirection: scrollDirection,
        itemBuilder: itemBuilder,
        separatorBuilder: (_, index) => showDivider
            ? Container(
                height: 0.5,
                width: double.infinity,
                color: TColors.grey,
                margin: EdgeInsetsDirectional.symmetric(vertical: TSizes.sm),
              )
            : SizedBox(width: separatorWidth, height: separatorHeight),
      ),
    );
  }
}
