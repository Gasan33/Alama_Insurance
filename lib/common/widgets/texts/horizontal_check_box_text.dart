import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class HorizontalCheckBoxText extends StatelessWidget {
  const HorizontalCheckBoxText({
    super.key,
    required this.value,
    required this.onChanged,
    required this.title, this.textStyle,
  });

  final bool value;
  final void Function(bool?) onChanged;
  final String title;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: TSizes.md,
          height: TSizes.md,
          child: Checkbox(
            side: BorderSide(
                color: THelperFunctions.isDarkMode(context)
                    ? TColors.darkPrimaryBorderColor
                    : TColors.lightPrimaryBorderColor),
            value: value,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(
          width: TSizes.sm,
        ),
        Expanded(
          child: Text(
            title,
            style:textStyle?? Theme.of(context).textTheme.labelLarge,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
