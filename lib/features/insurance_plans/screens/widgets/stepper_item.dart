import 'package:flutter/material.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class StepperItem extends StatelessWidget {
  final String title;
  final int index;
  final int currentIndex;
  final bool isLast;

  const StepperItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.isLast,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    final isActive = index == currentIndex;
    final isCompleted = currentIndex > index;
    final isReached = currentIndex >= index;

    final stepCircle = _buildStep(
      context,
      dark,
      isActive,
      isReached,
      isCompleted,
    );
    final stepTitle = _buildTitle(
      context,
      dark,
      isActive,
      isReached,
      isCompleted,
    );

    if (isLast) {
      return SizedBox(
        height: 72,
        child: Stack(
          alignment: AlignmentGeometry.directional(0, 0),
          children: [
            Align(alignment: AlignmentDirectional.topCenter, child: stepCircle),
            Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: stepTitle,
            ),
          ],
        ),
      );
    }

    return Flexible(
      child: SizedBox(
        height: 72,
        child: Stack(
          // mainAxisSize: MainAxisSize.min,
          // alignment: AlignmentGeometry.directional(0, 0),
          children: [
            Align(
              alignment: AlignmentDirectional.topCenter,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  stepCircle,
                  Flexible(child: _buildLineConnector(isReached)),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional.bottomStart,
              child: stepTitle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(
    BuildContext context,
    bool dark,
    bool isActive,
    bool isReached,
    bool isCompleted,
  ) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted
            ? TColors.primary
            : isActive
            ? TColors.primary
            : dark
            ? TColors.blackContainer
            : TColors.white,
        border: Border.all(
          width: 2,
          color: isReached ? TColors.primary : TColors.softGrey,
        ),
      ),
      alignment: Alignment.center,
      child: isCompleted
          ? const Icon(Icons.check, size: 16, color: Colors.white)
          : Text(
              '${index + 1}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: isActive ? Colors.white : TColors.darkGrey,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }

  Widget _buildTitle(
    BuildContext context,
    bool dark,
    bool isActive,
    bool isReached,
    bool isCompleted,
  ) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelSmall!.copyWith(
          color: isActive
              ? TColors.primary
              : isReached
              ? TColors.primary
              : isCompleted
              ? TColors.primary
              : TColors.grey,
          fontWeight: FontWeight.w600,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 3,
      ),
    );
  }

  Widget _buildLineConnector(bool isReached) {
    final color = isReached ? TColors.primary : TColors.darkGrey;
    return SizedBox(
      height: 2,
      child: Row(
        children: List.generate(
          24,
          (index) => Flexible(
            child: Container(
              color: index.isEven ? Colors.transparent : color,
              height: 2,
            ),
          ),
        ),
      ),
    );
  }
}
