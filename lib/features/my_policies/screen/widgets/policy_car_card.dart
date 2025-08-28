import 'package:hugeicons/hugeicons.dart';
import '../../../../common/widgets/texts/horizontal_icon_text.dart';
import '../../../../data/services/exporter.dart';
import '../../../../utils/constants/icons_strings.dart';
import '../../model/policy_car_model.dart';
import 'package:flutter_dash/flutter_dash.dart';

class PolicyCarCard extends StatelessWidget {
  const PolicyCarCard({super.key, required this.carModel});

  final PolicyCarModel carModel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TRoundedContainer(
      showBorder: false,
      shadow: TShadowStyle.hexagonShadow,
      padding: const EdgeInsets.all(TSizes.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(TSizes.sm),
            child: Image.asset(
              carModel.carImage,
              width: 100,
              height: 100,
              fit: BoxFit.fitWidth,
            ),
          ),
          const SizedBox(width: TSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            carModel.carName,
                            style: textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            HugeIcons.strokeRoundedNewReleases,
                            size: 18,
                            color: TColors.primary,
                          ),
                        ],
                      ),
                    ),
                    TRoundedContainer(
                      borderColor: _statusColor(carModel.status.tr),
                      radius: TSizes.sm,
                      padding: const EdgeInsets.symmetric(
                        horizontal: TSizes.sm,
                        vertical: TSizes.xs,
                      ),
                      child: Text(
                        carModel.status.tr,
                        style: textTheme.labelMedium!.copyWith(
                          color: _statusColor(carModel.status.tr),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: TSizes.sm),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _InfoRow(
                            icon: TIcons.platNumberIcon,
                            label: carModel.plateNumber,
                          ),
                          const SizedBox(height: TSizes.sm),
                          _InfoRow(
                            icon: TIcons.insuranceCertificateIcon,
                            label: carModel.certificateNumber,
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton(
                      shape: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Get.isDarkMode
                              ? TColors.darkPrimaryBorderColor
                              : TColors.lightPrimaryBorderColor,
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Get.locale == english
                              ? Radius.circular(TSizes.md)
                              : Radius.circular(0),
                          bottomLeft: Radius.circular(TSizes.md),
                          bottomRight: Radius.circular(TSizes.md),
                          topRight: Get.locale == english
                              ? Radius.circular(0)
                              : Radius.circular(TSizes.md),
                        ),
                      ),
                      color: Get.isDarkMode
                          ? TColors.darkContainer
                          : TColors.white,
                      itemBuilder: (context) => carModel.actions
                          .map(
                            (action) => PopupMenuItem(
                              height: TSizes.iconLg,
                              onTap: () => showDialog(
                                context: context,
                                builder: (_) => const SizedBox(),
                              ),
                              child: HorizontalIconText(
                                icon: action.iconPath,
                                iconColor: TColors.primary,
                                title: action.title,
                                isSub: false,
                              ),
                            ),
                          )
                          .toList(),
                      child: Icon(
                        Icons.more_vert_outlined,
                        color: TColors.primary,
                        size: TSizes.iconMd,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: TSizes.sm),
                carModel.status.tr == TTexts.activeTitle.tr
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "${carModel.validUntil.day} ",
                                  style: textTheme.bodySmall,
                                ),
                                TextSpan(
                                  text: THelperFunctions.monthAbbr(
                                    carModel.validUntil.month,
                                  ),
                                  style: textTheme.bodySmall!.copyWith(
                                    color: TColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: " ${carModel.validUntil.year}",
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: TSizes.sm),
                          Dash(
                            direction: Axis.vertical,
                            length: TSizes.md,
                            dashLength: 3,
                            dashColor: TColors.primary,
                            dashGap: 3,
                            dashThickness: 1,
                          ),
                          const SizedBox(width: TSizes.sm),
                          Text(
                            TTexts.inclusiveTitle.tr,
                            style: textTheme.bodySmall!.copyWith(
                              color: TColors.primary,
                            ),
                          ),
                        ],
                      )
                    : _InfoRow(
                        icon: TIcons.endedIcon,
                        label: carModel.expiryText,
                        textStyle: textTheme.labelSmall!,
                      ),
                const SizedBox(height: TSizes.sm),
                carModel.status.tr == TTexts.activeTitle.tr
                    ? Center(
                        child: Text.rich(
                          TextSpan(
                            children: _styledExpiryText(
                              carModel.expiryText,
                              textTheme.labelSmall!,
                            ),
                          ),
                        ),
                      )
                    : Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TRoundedContainer(
                          onPressed: () {},
                          backgroundColor: TColors.primary,
                          showBorder: false,
                          height: 18,
                          width: 88,
                          radius: 4,
                          child: Center(
                            child: Text(
                              TTexts.renewNowTitle.tr,
                              style: textTheme.labelSmall!.apply(
                                color: TColors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    if (status == TTexts.activeTitle.tr) return TColors.primary;
    if (status == TTexts.endedTitle.tr) return TColors.red;
    return TColors.primary;
  }

  List<TextSpan> _styledExpiryText(String text, TextStyle baseStyle) {
    final regex = RegExp(r'(\d+|\D+)');
    return regex.allMatches(text).map((match) {
      final part = match.group(0)!;
      final isNumber = RegExp(r'^\d+\$').hasMatch(part);
      return TextSpan(
        text: part,
        style: baseStyle.copyWith(
          color: isNumber ? TColors.primary : TColors.grey,
          fontWeight: isNumber ? FontWeight.w600 : FontWeight.normal,
        ),
      );
    }).toList();
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, this.textStyle});

  final String icon;
  final String label;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(icon, height: TSizes.md),
        const SizedBox(width: TSizes.sm),
        Expanded(
          child: Text(
            label.tr,
            style: textStyle ?? Theme.of(context).textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
