import 'package:alama/common/widgets/icons/dotted_rounded_border_icon.dart';
import 'package:alama/utils/constants/icons_strings.dart';

import '../../../../data/services/exporter.dart';
import '../../model/claim_car_model.dart';

class ClaimCarCard extends StatelessWidget {
  const ClaimCarCard({super.key, required this.car});

  final ClaimCarModel car;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TRoundedContainer(
      showBorder: false,
      shadow: TShadowStyle.hexagonShadow,
      padding: const EdgeInsets.all(TSizes.md),
      child: Row(
        children: [
          DottedRoundedBorderIcon(
            icon: TIcons.claimsCarIcon,
            backgroundColor: TColors.secondary,
          ),
          const SizedBox(width: TSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Claim ID and Status
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        car.claimId,
                        style: textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: TColors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TRoundedContainer(
                      borderColor: _statusColor(car.status),
                      radius: TSizes.sm,
                      padding: const EdgeInsets.symmetric(
                        horizontal: TSizes.sm,
                        vertical: TSizes.xs,
                      ),
                      child: Text(
                        car.status.tr,
                        style: textTheme.labelMedium!.copyWith(
                          color: _statusColor(car.status),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: TSizes.sm),

                /// Car Model and Plate
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        car.carModel,
                        style: textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    _InfoRow(
                      icon: TIcons.platNumberIcon,
                      label: car.plateNumber,
                    ),
                  ],
                ),
                const SizedBox(height: TSizes.sm),

                /// Claim Type
                Text(
                  TTexts.brokenTitle.tr,
                  style: textTheme.labelLarge!.copyWith(
                    color: TColors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: TSizes.xs),

                /// Location | Date | Time
                Wrap(
                  spacing: TSizes.sm,
                  children: [
                    _ClaimMeta(text: car.location),
                    const _ClaimDivider(),
                    _ClaimMeta(text: _formatDate(car.dateTime)),
                    const _ClaimDivider(),
                    _ClaimMeta(text: _formatTime(car.dateTime)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    if (status == TTexts.claimAcceptedLabel.tr) return TColors.green;
    if (status == TTexts.claimUnderReviewLabel.tr) return TColors.primary;
    if (status == TTexts.claimRejectedLabel.tr) return TColors.red;
    return TColors.primary;
  }

  String _formatDate(DateTime dateTime) {
    // Use intl package for better formatting if needed
    return "${dateTime.day.toString().padLeft(2, '0')} "
        "${THelperFunctions.monthAbbr(dateTime.month)}, ${dateTime.year}";
  }

  String _formatTime(DateTime dateTime) {
    return "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}pm";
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


class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(icon, height: TSizes.md),
        const SizedBox(width: TSizes.sm),
        Text(
          label.tr,
          style: Theme.of(context).textTheme.bodySmall,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
