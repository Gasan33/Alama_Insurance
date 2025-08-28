import '../../../../data/services/exporter.dart';
import '../../../../utils/constants/icons_strings.dart';

class InsuranceCard extends StatelessWidget {
  const InsuranceCard({super.key, required this.isArabic});
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
      height: 310,
      width: double.infinity,
      margin: EdgeInsetsDirectional.symmetric(horizontal: TSizes.defaultSpace),
      isGradient: true,
      backgroundColor: TColors.primary,
      showBorder: false,
      gradient: TColors.linerGradient,
      padding: const EdgeInsets.all(TSizes.md),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderRow(),
              const SizedBox(height: TSizes.sm),
              _InfoRow(icon: TIcons.idIcon, label: "12345678"),
              const SizedBox(height: TSizes.sm),
              _InfoRow(icon: TIcons.calendarEndIcon, label: "16 NOV 2025"),
              const SizedBox(height: TSizes.sm),
              Image.asset(
                TImage.car1,
                height: 140,
                width: double.infinity,
                fit: BoxFit.fitHeight,

              ),
            ],
          ),
          PositionedDirectional(
            bottom: 0,
            end: 0,
            child: GestureDetector(
              onTap: () {
                // Handle tap
              },
              child: Row(
                children: [
                  Text(
                    TTexts.detailsTitle.tr,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: TColors.primary,
                    ),
                  ),
                  const SizedBox(width: TSizes.xs),
                  SizedBox(
                    height: TSizes.iconXs,
                    width: TSizes.iconXs,
                    child: SvgPicture.asset(
                      isArabic ? TIcons.rightArrowIcon : TIcons.leftArrowIcon,
                      fit: BoxFit.contain,
                      colorFilter: const ColorFilter.mode(TColors.primary, BlendMode.srcIn),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          TTexts.insuranceTitle.tr,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: TColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        TRoundedContainer(
          height: 32,
          backgroundColor: TColors.green,
          radius: TSizes.sm,
          padding: const EdgeInsets.symmetric(horizontal: TSizes.md),
          child: Row(
            children: [
              Text(
                TTexts.activeTitle.tr,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: TColors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: TSizes.sm),
              SvgPicture.asset(
                TIcons.securityCheck,
                height: TSizes.md,
                colorFilter: const ColorFilter.mode(TColors.white, BlendMode.srcIn),
              ),
            ],
          ),
        ),
      ],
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
        SvgPicture.asset(
          icon,
          height: 24,
          colorFilter: const ColorFilter.mode(TColors.white, BlendMode.srcIn),
        ),
        const SizedBox(width: TSizes.sm),
        Text(
          label.tr,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: TColors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

