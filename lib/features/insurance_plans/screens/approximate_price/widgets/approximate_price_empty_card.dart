import 'package:dotted_border/dotted_border.dart';
import '../../../../../data/services/exporter.dart';

class ApproximatePriceEmptyCard extends StatelessWidget {
  const ApproximatePriceEmptyCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        dashPattern: const [2, 2],
        strokeWidth: 1,
        radius: Radius.circular(TSizes.md),
        color: TColors.primary,
      ),
      child: TRoundedContainer(
        backgroundColor: TColors.secondary,
        width: double.infinity,
        showBorder: false,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              TTexts.priceNotCalculatedYet.tr,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(
              TTexts.enterVehicleDataAndCalculate.tr,
            ),
          ],
        ),
      ),
    );
  }
}
