import 'package:alama/utils/constants/icons_strings.dart';
import 'package:animated_custom_dropdown/custom_dropdown.dart';

import '../../../../data/services/exporter.dart';
import '../../../../utils/validators/validation.dart';

class CustomDropDownField extends StatelessWidget {
  const CustomDropDownField({
    super.key,
    this.height = 56,
    this.iconSize = TSizes.iconMd,
    this.hintTextStyle,
    required this.items,
    this.onChanged,
    required this.hintText,
    this.prefixIcon,  this.validate=false, this.initialItem,
  });

  final String? hintText, prefixIcon,initialItem;
  final double height, iconSize;
  final TextStyle? hintTextStyle;
  final List<String> items;
  final dynamic Function(String?)? onChanged;
  final bool validate;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Center(
      child: CustomDropdown<String>.search(
        hintText: hintText,
        items: items,
        searchHintText: TTexts.searchLabel.tr,
        initialItem: initialItem,
        validator:validate? (value) => TValidator.validateEmptyText(hintText, value):null,
        decoration: CustomDropdownDecoration(
          headerStyle: hintTextStyle ?? Theme.of(context).textTheme.bodyMedium,
          listItemStyle:
              hintTextStyle ?? Theme.of(context).textTheme.bodyMedium,
          hintStyle: hintTextStyle ?? Theme.of(context).textTheme.bodyMedium,
          expandedSuffixIcon: SvgPicture.asset(
            TIcons.clearIcon,
            height: TSizes.iconXs,
            width: TSizes.iconXs,
            colorFilter: ColorFilter.mode(
              dark ? TColors.darkIconColor : TColors.lightIconColor,
              BlendMode.srcIn,
            ),
          ),
          closedSuffixIcon: SvgPicture.asset(
            TIcons.arrowDownIcon,
            height: TSizes.iconXs,
            width: TSizes.iconXs,
            colorFilter: ColorFilter.mode(
              dark ? TColors.darkIconColor : TColors.lightIconColor,
              BlendMode.srcIn,
            ),
          ),
          closedFillColor: dark ? TColors.dark : TColors.white,
          expandedFillColor: dark ? TColors.dark : TColors.white,
          searchFieldDecoration: SearchFieldDecoration(
            fillColor: dark ? TColors.dark : TColors.white,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: dark
                    ? TColors.darkPrimaryBorderColor
                    : TColors.lightPrimaryBorderColor,
              ),
            ),
          ),
          prefixIcon: prefixIcon != null
              ? SvgPicture.asset(
                  prefixIcon!,
                  height: iconSize,
                  width: iconSize,
                  colorFilter: ColorFilter.mode(
                    dark ? TColors.darkIconColor : TColors.primary,
                    BlendMode.srcIn,
                  ),
                )
              : SizedBox(),
          closedBorder: Border.all(
            width: 1,
            color: dark
                ? TColors.darkPrimaryBorderColor
                : TColors.lightPrimaryBorderColor,
          ),
        ),
        excludeSelected: false,
        onChanged: onChanged,
      ),
    );
  }
}
