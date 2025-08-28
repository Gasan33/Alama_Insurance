import 'package:alama/data/services/exporter.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/texts/horizontal_title_sub_title_widget.dart';
import '../../../../utils/constants/icons_strings.dart';
import '../../../../utils/popups/approximate_price_popups/approximate_price_screen_info_popup.dart';
import '../../controllers/approximate_price_controller/approximate_price_controller.dart';
import 'widgets/approximate_price_empty_card.dart';
import 'widgets/approximate_price_price_card.dart';
import 'widgets/approximate_price_vehicle_form.dart';

class ApproximatePriceScreen extends StatelessWidget {
  const ApproximatePriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ApproximatePriceController());

    return Scaffold(
      appBar: TAppBar(
        title: Text(
          TTexts.vehicleApproximatePriceTitle.tr,
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsGeometry.directional(
              end: TSizes.defaultSpace,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => ApproximatePriceScreenInfoPopup(
                      onPressed: () => Get.back(),
                    ),
                  ),
                ),
                const SizedBox(width: TSizes.md),
                SvgPicture.asset(
                  TIcons.starShape3,
                  height: 32,
                  colorFilter: ColorFilter.mode(
                    THelperFunctions.isDarkMode(context)
                        ? TColors.darkFontColor
                        : TColors.dark,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: TSizes.defaultSpace),

            HorizontalTitleSubTitleWidget(
              title: TTexts.approximatePrice.tr,
              subTitle: TTexts.approximatePriceNote.tr,
              crossAxisAlignment: CrossAxisAlignment.start,
              subTitleAlign: TextAlign.start,
            ),

            const SizedBox(height: TSizes.defaultSpace),

            ApproximatePriceVehicleForm(),

            const SizedBox(height: TSizes.defaultSpace),

            Obx(
                  () => controller.estimatedPrice.value == null
                  ? ApproximatePriceEmptyCard()
                  : ApproximatePricePriceCard(),
            ),
          ],
        ),
      ),
    );
  }
}
