import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';
import '../../../utils/helpers/helper_functions.dart';

class CustomRadioButtonGroup extends FormField<int> {
  CustomRadioButtonGroup({
    super.key,
    required List<String> options,
    required int selectedIndex,
    required ValueChanged<int> onChanged,
    super.validator,
    AutovalidateMode super.autovalidateMode = AutovalidateMode.disabled,
    double spaceBetweenRadioAndText = TSizes.md,
    TextStyle? textStyle,
    VoidCallback? onPressed,
  }) : super(
          initialValue: selectedIndex,
          builder: (FormFieldState<int> state) {
            final isDark = THelperFunctions.isDarkMode(state.context);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  runSpacing: TSizes.sm,
                  children: List.generate(options.length, (index) {
                    final isSelected = state.value == index;

                    return InkWell(
                      onTap: () {
                        state.didChange(index);
                        onChanged(index);
                        onPressed?.call();
                      },
                      borderRadius: BorderRadius.circular(100),
                      child: SizedBox(
                        width: TDeviceUtils.getScreenWidth(Get.context!) *0.25,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isDark
                                      ? TColors.darkerGrey
                                      : TColors.grey,
                                ),
                              ),
                              child: AnimatedContainer(
                                duration:
                                    const Duration(milliseconds: 250),
                                height: TSizes.md,
                                width: TSizes.md,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: isSelected
                                      ? const RadialGradient(
                                          colors: [TColors.secondary, TColors.primary])
                                      : null,
                                  color: isSelected
                                      ? TColors.white
                                      : TColors.softGrey,
                                ),
                                child: isSelected
                                    ? const Icon(Icons.check,
                                        size: 14, color: TColors.white)
                                    : const SizedBox.shrink(),
                              ),
                            ),
                            SizedBox(width: spaceBetweenRadioAndText),
                            Text(
                              options[index],
                              style: textStyle ??
                                  Theme.of(state.context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        color: isDark
                                            ? TColors.darkFontColor
                                            : TColors.primary,
                                      ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      state.errorText!,
                      style: TextStyle(
                        color: Theme.of(state.context).colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            );
          },
        );
}
