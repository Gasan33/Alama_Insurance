import '../../../../../../../../common/widgets/texts/horizontal_check_box_text.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_vehicle_info_controller.dart';

class RenewAdditionalCoverageSection extends StatelessWidget {
  const RenewAdditionalCoverageSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RenewVehicleInfoController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TTexts.additionalCoverageQuestion.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(TTexts.war.tr, controller.warCoverage, context),
        _buildCheckbox(TTexts.riots.tr, controller.riotCoverage, context),
        _buildCheckbox(TTexts.naturalDisasters.tr, controller.naturalDisastersCoverage, context),

        const SizedBox(height: TSizes.spaceBtwItems),
        const Divider(),
        const SizedBox(height: TSizes.spaceBtwItems),

        Text(
          TTexts.previousIncidentsText.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.previousIncidentsController,
          maxLines: 5,
          decoration: InputDecoration(labelText: TTexts.previousIncidents.tr),
          validator: (value) =>
              TValidator.validateEmptyText(TTexts.previousIncidents.tr, value),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(
          TTexts.additionalInsuranceQuestion.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(TTexts.carDriver.tr, controller.carDriverCoverage, context),
        _buildCheckbox(
            TTexts.freeTransportedPersons.tr,
            controller.freeTransportedPersonsCoverage,
            context),
        Obx(() => AnimatedContainer(
          width: TDeviceUtils.getScreenWidth(context),
          height: controller.freeTransportedPersonsCoverage.value ? 100 : 0,
          margin: EdgeInsetsDirectional.only(
            bottom: controller.freeTransportedPersonsCoverage.value
                ? TSizes.md
                : 0,
          ),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          color: Colors.transparent,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(TTexts.mentionTheirNumbers.tr),
                const SizedBox(height: TSizes.md),
                TextFormField(
                  controller:
                  controller.freeTransportedPersonsNumberController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: TTexts.numbers.tr),
                  validator: (value) =>
                      TValidator.validateEmptyText(TTexts.numbers.tr, value),
                ),
                const SizedBox(height: TSizes.md),
              ],
            ),
          ),
        )),

        _buildCheckbox(
            TTexts.radioRecorder.tr, controller.radioRecorderCoverage, context),
      ],
    );
  }

  Widget _buildCheckbox(String title, RxBool value, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: TSizes.md),
      child: Obx(() => HorizontalCheckBoxText(
        title: title,
        value: value.value,
        onChanged: (val) => value.value = val ?? false,
        textStyle: Theme.of(context).textTheme.bodyMedium,
      )),
    );
  }
}
