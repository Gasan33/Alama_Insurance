import '../../../../../../data/services/exporter.dart';
import '../../../../../../utils/constants/icons_strings.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.title,
    this.subTitle,
    this.titleStyle,
    this.subTitleStyle,
    required this.icon,
    this.onTap,
  });

  final String title, icon;
  final String? subTitle;
  final TextStyle? titleStyle, subTitleStyle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        // height: 56,
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: TSizes.defaultSpace,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  icon,
                  height: TSizes.iconLg,
                  width: TSizes.iconLg,
                  colorFilter: ColorFilter.mode(
                    TColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: TSizes.lg),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style:
                          titleStyle ??
                          Theme.of(context).textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    if (subTitle != null)
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.7,
                        child: Text(
                          subTitle!,
                          maxLines: 2,
                          style:
                              subTitleStyle ??
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                color: TColors.grey,
                              ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            SvgPicture.asset(
              Get.locale == arabic
                  ? TIcons.rightArrowIcon
                  : TIcons.leftArrowIcon,
              height: TSizes.iconSm,
              width: TSizes.iconSm,
            ),
          ],
        ),
      ),
    );
  }
}
