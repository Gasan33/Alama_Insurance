import 'package:alama/common/widgets/buttons/custom_out_line_button.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/new_insurance_screen.dart';
import 'package:dotted_border/dotted_border.dart';
import '../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../common/widgets/texts/dotted_rounded_border_title.dart';
import '../../../../../data/services/exporter.dart';
import '../../../controllers/approximate_price_controller/approximate_price_controller.dart';

class ApproximatePricePriceCard extends StatelessWidget {
  const ApproximatePricePriceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ApproximatePriceController.instance;

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          DottedBorder(
            options: RoundedRectDottedBorderOptions(
              dashPattern: const [2, 2],
              strokeWidth: 1,
              radius: Radius.circular(TSizes.md),
              color: TColors.primary,
            ),
            child: TRoundedContainer(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              showBorder: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    TTexts.approximatePrice.tr,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),

                  /// Price & Range
                  Text(
                    THelperFunctions().formatCurrency(
                      controller.insuranceDetails['total'] ?? 0,
                    ),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${TTexts.priceRange.tr}: ${THelperFunctions().formatCurrency(controller.minPrice.value ?? 0)} — ${THelperFunctions().formatCurrency(controller.maxPrice.value ?? 0)}',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 12),
                  Text('${TTexts.netPremium.tr}: ${THelperFunctions().formatCurrency(controller.insuranceDetails['netPremium'] ?? 0)}'),
                  Text('${TTexts.stampDuty.tr}: ${THelperFunctions().formatCurrency(controller.insuranceDetails['stampDuty'] ?? 0)}'),
                  Text('${TTexts.supervision.tr}: ${THelperFunctions().formatCurrency(controller.insuranceDetails['supervision'] ?? 0)}'),
                  Text('${TTexts.supportTax.tr}: ${THelperFunctions().formatCurrency(controller.insuranceDetails['supportTax'] ?? 0)}'),
                  Text('${TTexts.issueFee.tr}: ${THelperFunctions().formatCurrency(controller.insuranceDetails['issueFee'] ?? 0)}'),
                  const SizedBox(height: TSizes.defaultSpace),

                  /// Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace),
                    child: PrimaryButton(
                      onPressed: () => Get.to(() => const NewInsuranceScreen()),
                      title: TTexts.getInsuranceQuote.tr,
                      loading: false.obs,
                      buttonBackgroundColor: TColors.green,
                    ),
                  ),
                  const SizedBox(height: TSizes.defaultSpace),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace),
                    child: CustomOutLineButton(
                      onPressed: controller.reset,
                      title: TTexts.clearAndEnterNewData.tr,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Floating Title
          PositionedDirectional(
            top: -20,
            start: MediaQuery.of(context).size.width / 3,
            child: DottedRoundedBorderTitle(title: TTexts.approximatePrice.tr),
          ),
        ],
      ),
    );
  }
}
