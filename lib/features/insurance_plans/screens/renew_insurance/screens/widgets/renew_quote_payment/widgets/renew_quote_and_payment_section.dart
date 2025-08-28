import 'package:alama/common/widgets/icons/dotted_circle_border_icon.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../../../../../../data/services/exporter.dart';

class RenewQuoteAndPaymentSection extends StatelessWidget {
  const RenewQuoteAndPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: DottedCircleBorderIcon(
            icon: TIcons.invoice,
            size: 120,
            iconSize: 56,
            backgroundColor: TColors.secondary,
          ),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        TRoundedContainer(
          showBorder: false,
          backgroundColor: TColors.softGrey,
          padding: const EdgeInsetsDirectional.all(TSizes.md),
          child: Column(
            children: [
               InvoiceLine(title: "Toyota Yaris", amount: "${TTexts.sdn.tr}190,000.30"),
              const SizedBox(height: TSizes.spaceBtwSections),
               InvoiceLine(title: "Toyota Yaris", amount: "${TTexts.sdn.tr}190,000.30"),
              const SizedBox(height: TSizes.spaceBtwSections),
               InvoiceLine(title: "Toyota Yaris", amount: "${TTexts.sdn.tr}190,000.30"),
              const SizedBox(height: TSizes.spaceBtwSections),
               InvoiceLine(
                title: TTexts.comprehensivePlan.tr,
                amount: "${TTexts.sdn.tr}190,000.30",
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              Row(
                children: List.generate(
                  150 ~/ 3,
                  (index) => Expanded(
                    child: Container(
                      color: index % 2 == 0
                          ? Colors.transparent
                          : THelperFunctions.isDarkMode(context)
                          ? TColors.grey
                          : TColors.primary,
                      height: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              InvoiceLine(
                title: TTexts.total.tr,
                amount: "${TTexts.sdn.tr}7,230,000.30",
                dashColor:TColors.blue,
                titleTextStyle: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: TColors.blue),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class InvoiceLine extends StatelessWidget {
  final String title;
  final String amount;
  final TextStyle? titleTextStyle;
  final Color? dashColor;

  const InvoiceLine({
    super.key,
    required this.title,
    required this.amount,
    this.titleTextStyle,
    this.dashColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: titleTextStyle ?? Theme.of(context).textTheme.bodyMedium,
        ),
        Expanded(
          child: Row(
            children: List.generate(
              150 ~/ 3,
              (index) => Expanded(
                child: Container(
                  color: index % 2 == 0
                      ? Colors.transparent
                      : THelperFunctions.isDarkMode(context)
                      ? TColors.grey
                      : dashColor ?? TColors.primary,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
        Text(
          amount,
          style: titleTextStyle ?? Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
