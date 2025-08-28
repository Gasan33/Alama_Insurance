import 'package:alama/common/widgets/icons/dotted_circle_border_icon.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../controllers/new_insurance_controllers/quote_and_payment_form_controller.dart';

class QuoteAndPaymentSection extends StatelessWidget {
  const QuoteAndPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = QuoteAndPaymentFormController.instance;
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
               InvoiceLine(title: TTexts.netPremium.tr, amount: THelperFunctions().formatCurrency(controller.insuranceDetails['netPremium'] ?? 0 )),
              const SizedBox(height: TSizes.spaceBtwSections),
               InvoiceLine(title: TTexts.stampDuty.tr, amount: THelperFunctions().formatCurrency(controller.insuranceDetails['stampDuty'] ?? 0)),
              const SizedBox(height: TSizes.spaceBtwSections),
               InvoiceLine(title: TTexts.supervision.tr, amount: THelperFunctions().formatCurrency(controller.insuranceDetails['supervision'] ?? 0)),
              const SizedBox(height: TSizes.spaceBtwSections),
               InvoiceLine(
                title: TTexts.supportTax.tr,
                amount: THelperFunctions().formatCurrency(controller.insuranceDetails['supportTax'] ?? 0),
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              InvoiceLine(
                title: TTexts.issueFee.tr,
                amount: THelperFunctions().formatCurrency(controller.insuranceDetails['issueFee'] ?? 0),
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
                amount: THelperFunctions().formatCurrency(
                  controller.insuranceDetails['total'] ?? 0,
                ),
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
