import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../controllers/renew_insurance_controllers/renew_vehicle_info_controller.dart';
import 'widgets/renew_additional_coverage_section.dart';
import 'widgets/renew_basic_vehicle_data_section.dart';
import 'widgets/renew_insurance_period_and_signature_section.dart';
import 'widgets/renew_ownership_and_insurance_details_section.dart';
import 'widgets/renew_previous_relationships_with_insurance_companies_section.dart';

class RenewVehicleInfoForm extends StatelessWidget {
  const RenewVehicleInfoForm({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RenewVehicleInfoController());

    return SingleChildScrollView(
      child: Form(
        key: controller.vehicleInfoFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.defaultSpace),
            SectionHeadingWithEditIcon(
              title: TTexts.basicVehicleDataTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            RenewBasicVehicleDataSection(),
            const SizedBox(height: TSizes.defaultSpace),
            SectionHeadingWithEditIcon(
              title: TTexts.ownershipAndInsuranceDetailsTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            const RenewOwnershipAndInsuranceDetailsSection(),

            const SizedBox(height: TSizes.defaultSpace),
            SectionHeadingWithEditIcon(
              title: TTexts.previouslyInsuredTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            const RenewPreviousRelationshipsWithInsuranceCompaniesSection(),
            const SizedBox(height: TSizes.spaceBtwItems),
            SectionHeadingWithEditIcon(
              title: TTexts.additionalCoverageTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            const RenewAdditionalCoverageSection(),
            const SizedBox(height: TSizes.spaceBtwItems),
            SectionHeadingWithEditIcon(
              title: TTexts.insurancePeriodAndSignatureTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            const RenewInsurancePeriodAndSignatureSection(),
            const SizedBox(height: TSizes.spaceBtwItems),

            PrimaryButton(
              onPressed: onContinuePressed,
              title: TTexts.next.tr,
              radius: 100,
              buttonBackgroundColor: TColors.primary,
              loading: false.obs,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),

            // CustomOutLineButton(title: TTexts.backLabel.tr,onPressed: onBackPressed,),
            const SizedBox(height: TSizes.defaultSpace*2),

          ],
        ),
      ),
    );
  }
}
