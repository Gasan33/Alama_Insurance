import 'package:alama/features/insurance_plans/controllers/new_insurance_controllers/vehicle_info_controller.dart';
import '../../../../../../../../common/widgets/layouts/yes_no_question.dart';
import '../../../../../../../../common/widgets/texts/horizontal_check_box_text.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/insurance_local_db.dart';
import '../../../../../../../../utils/validators/validation.dart';

class PreviousRelationshipsWithInsuranceCompaniesSection
    extends StatelessWidget {
  const PreviousRelationshipsWithInsuranceCompaniesSection({super.key});
  void _saveToStorage(String key, TextEditingController controller) {
    InsuranceInfoLocalDb().saveOneField(key, controller.text.trim());
  }
  @override
  Widget build(BuildContext context) {
    final controller = VehicleInfoController.instance;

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
          saveKey: "wasPolicyCancelled",
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.refusedInsurance.tr,
          value: controller.companyRefused,
          context: context,
          saveKey: "wasPolicyRejected",
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.increasedInstallments.tr,
          value: controller.installmentIncreased,
          context: context,
          saveKey: "wasPremiumIncreased",
        ),
        const SizedBox(height: TSizes.md),

        _buildCheckbox(
          title: TTexts.lossSharingRequired.tr,
          value: controller.lossSharingRequired,
          context: context,
          saveKey: "wasLossShared",

        ),

        const SizedBox(height: TSizes.spaceBtwSections),

        YesNoQuestion(
          text: TTexts.selectDriversDiscount.tr,
          selectedIndex: controller.selectedDriversDiscount,
          saveKey: "wantsSpecificDriversDiscount",
          onPressed: ()=>InsuranceInfoLocalDb().saveOneField("wantsSpecificDriversDiscount", controller.selectedDriversDiscount.value == 0 ?true:false),
        ),
        Obx(
              () => AnimatedContainer(
            width: TDeviceUtils.getScreenWidth(context),
            height: controller.selectedDriversDiscount.value == 0 ? 200 : 0,
            margin: EdgeInsetsDirectional.only(
              bottom: controller.selectedDriversDiscount.value == 0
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
                    onChanged: (value) {
                      _saveToStorage("specificDriverNames", controller.selectedDriversDiscountController);
                    },
                    validator: controller.selectedDriversDiscount.value == 0?(value) =>
                        TValidator.validateEmptyText(TTexts.driverNames.tr, value):null,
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
          if (saveKey != null) {InsuranceInfoLocalDb().saveOneField(saveKey, val);}
        },
        textStyle: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
