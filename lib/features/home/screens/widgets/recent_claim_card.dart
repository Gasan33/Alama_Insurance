import '../../../../common/widgets/icons/circular_icon.dart';
import '../../../../data/services/exporter.dart';
import '../../../../utils/constants/icons_strings.dart';

class RecentClaimCard extends StatelessWidget {
  final bool isArabic;

  const RecentClaimCard({super.key, required this.isArabic});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TCircularIcon(
          icon: TIcons.recentClaimIcon,
          showBorder: false,
          backgroundColor: TColors.secondary,
          height: 40,
          width: 40,
          padding: 10,
        ),
        const SizedBox(width: TSizes.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "LA0029030117",
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: TColors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                TTexts.brokenTitle.tr,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  color: TColors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Wrap(
                spacing: TSizes.sm,
                children:  [
                  _ClaimMeta(text: TTexts.lagosTitle.tr),
                  _ClaimDivider(),
                  _ClaimMeta(text: "02 Jan, 2022"),
                  _ClaimDivider(),
                  _ClaimMeta(text: "16:44pm"),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: TSizes.sm),
        SvgPicture.asset(isArabic ? TIcons.rightArrowIcon : TIcons.leftArrowIcon),
      ],
    );
  }
}

class _ClaimMeta extends StatelessWidget {
  final String text;

  const _ClaimMeta({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium!.copyWith(
        color: TColors.grey,
        fontWeight: FontWeight.w300,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}

class _ClaimDivider extends StatelessWidget {
  const _ClaimDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.5,
      height: 12,
      color: TColors.grey,
    );
  }
}
