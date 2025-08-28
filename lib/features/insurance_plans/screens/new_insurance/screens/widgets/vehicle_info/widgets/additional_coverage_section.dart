import 'package:alama/common/widgets/texts/horizontal_icon_text.dart';
import 'package:alama/utils/constants/icons_strings.dart';

import '../../../../../../../../common/widgets/texts/horizontal_check_box_text.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/insurance_local_db.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/new_insurance_controllers/vehicle_info_controller.dart';

class AdditionalCoverageSection extends StatelessWidget {
  const AdditionalCoverageSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = VehicleInfoController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TTexts.additionalCoverageQuestion.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.war.tr,
          value: controller.warCoverage,
          context: context,
          saveKey: "coverageWar",
        ),
        _buildCheckbox(
          title: TTexts.riots.tr,
          value: controller.riotCoverage,
          context: context,
          saveKey: "coverageRiots",
        ),
        _buildCheckbox(
         title:  TTexts.naturalDisasters.tr,
        value:   controller.naturalDisastersCoverage,
         context:  context,
          saveKey: "coverageNaturalDisasters",

        ),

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
          onChanged: (value) {
            InsuranceInfoLocalDb().saveOneField("accidentHistory", value);
          },
          validator: (value) =>
              TValidator.validateEmptyText(TTexts.previousIncidents.tr, value),
        ),
        const SizedBox(height: TSizes.sm),
HorizontalIconText(icon: TIcons.infoIcon, title: TTexts.noAccidentInfo.tr),
        const SizedBox(height: TSizes.spaceBtwSections),
        Text(
          TTexts.additionalInsuranceQuestion.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
        title:   TTexts.carDriver.tr,
        value:   controller.carDriverCoverage,
         context:  context,
          saveKey: "additionalDriverCoverage",
        ),
        _buildCheckbox(
        title:   TTexts.freeTransportedPersons.tr,
       value:    controller.freeTransportedPersonsCoverage,
        context:   context,
          saveKey: "passengerCoverage",
        ),
        Obx(
          () => AnimatedContainer(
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
                    onChanged: (value) =>value==""?null:
                      InsuranceInfoLocalDb().saveOneField(
                          "passengerCoveredCount",
                          value)
                    ,
                    validator:controller.freeTransportedPersonsCoverage.value ? (value) =>
                        TValidator.validateEmptyText(TTexts.numbers.tr, value):null,
                  ),
                  const SizedBox(height: TSizes.md),
                ],
              ),
            ),
          ),
        ),

        _buildCheckbox(
          title: TTexts.radioRecorder.tr,
          value: controller.radioRecorderCoverage,
          context: context,
          saveKey: "radioCoverage",

        ),
      ],
    );
  }

  Widget _buildCheckbox({
    required String title,
    String? saveKey,
    required RxBool value,
    required BuildContext context,
  }) {
    return Obx(
      () => HorizontalCheckBoxText(
        title: title,
        value: value.value,
        onChanged: (val) {
          value.value = val!;
          if (saveKey != null) {
            InsuranceInfoLocalDb().saveOneField(saveKey, val);
          }
        },
        textStyle: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
