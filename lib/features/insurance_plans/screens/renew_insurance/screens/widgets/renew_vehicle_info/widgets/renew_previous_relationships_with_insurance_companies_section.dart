import '../../../../../../../../common/widgets/layouts/yes_no_question.dart';
import '../../../../../../../../common/widgets/texts/horizontal_check_box_text.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_vehicle_info_controller.dart';

class RenewPreviousRelationshipsWithInsuranceCompaniesSection
    extends StatelessWidget {
  const RenewPreviousRelationshipsWithInsuranceCompaniesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RenewVehicleInfoController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TTexts.previousInsuranceCompany.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.terminatedContract.tr,
          value: controller.terminatedContract,
          context: context,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.refusedInsurance.tr,
          value: controller.companyRefused,
          context: context,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.increasedInstallments.tr,
          value: controller.installmentIncreased,
          context: context,
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.lossSharingRequired.tr,
          value: controller.lossSharingRequired,
          context: context,
        ),

        const SizedBox(height: TSizes.spaceBtwSections),

        YesNoQuestion(
          text: TTexts.selectDriversDiscount.tr,
          selectedIndex: controller.selectedDriversDiscount,
        ),
        Obx(
              () => AnimatedContainer(
            width: TDeviceUtils.getScreenWidth(context),
            height: controller.selectedDriversDiscount.value == 1 ? 200 : 0,
            margin: EdgeInsetsDirectional.only(
              bottom: controller.selectedDriversDiscount.value == 1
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
                  Text(TTexts.mentionDriverNames.tr),
                  const SizedBox(height: TSizes.md),
                  TextFormField(
                    controller: controller.selectedDriversDiscountController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      labelText: TTexts.driverNames.tr,
                    ),
                    validator: (value) =>
                        TValidator.validateEmptyText(TTexts.driverNames.tr, value),
                  ),
                  const SizedBox(height: TSizes.md),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCheckbox({
    required String title,
    required RxBool value,
    required BuildContext context,
  }) {
    return Obx(
      () => HorizontalCheckBoxText(
        title: title,
        value: value.value,
        onChanged: (val) => value.value = val!,
        textStyle: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
