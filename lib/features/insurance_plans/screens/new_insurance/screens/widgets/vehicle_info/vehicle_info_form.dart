import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/vehicle_info/widgets/insurance_period_and_signature_section.dart';
import '../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';
import '../../../../../controllers/new_insurance_controllers/vehicle_info_controller.dart';
import 'widgets/additional_coverage_section.dart';
import 'widgets/basic_vehicle_data_section.dart';
import 'widgets/ownership_and_insurance_details_section.dart';
import 'widgets/previous_relationships_with_insurance_companies_section.dart';

class VehicleInfoForm extends StatelessWidget {
  const VehicleInfoForm({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VehicleInfoController());

    return SingleChildScrollView(
      child: Obx(
        () => controller.loading.value
            ? CircularProgressIndicator()
            : Form(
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
                    BasicVehicleDataSection(),
                    const SizedBox(height: TSizes.defaultSpace),
                    SectionHeadingWithEditIcon(
                      title: TTexts.ownershipAndInsuranceDetailsTitle.tr,
                      showEditButton: false,
                    ),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    const OwnershipAndInsuranceDetailsSection(),

                    const SizedBox(height: TSizes.defaultSpace),
                    SectionHeadingWithEditIcon(
                      title: TTexts.previouslyInsuredTitle.tr,
                      showEditButton: false,
                    ),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    const PreviousRelationshipsWithInsuranceCompaniesSection(),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    SectionHeadingWithEditIcon(
                      title: TTexts.additionalCoverageTitle.tr,
                      showEditButton: false,
                    ),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    const AdditionalCoverageSection(),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    SectionHeadingWithEditIcon(
                      title: TTexts.insurancePeriodAndSignatureTitle.tr,
                      showEditButton: false,
                    ),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    const InsurancePeriodAndSignatureSection(),
                    const SizedBox(height: TSizes.spaceBtwItems),

                    PrimaryButton(
                      onPressed: onContinuePressed,
                      title: TTexts.next.tr,
                      radius: 100,
                      buttonBackgroundColor: TColors.primary,
                      loading:
                          NewInsuranceFormController.instance.buttonLoading,
                    ),
                    const SizedBox(height: TSizes.spaceBtwItems),

                    CustomOutLineButton(
                      title: TTexts.backLabel.tr,
                      onPressed: onBackPressed,
                    ),
                    const SizedBox(height: TSizes.defaultSpace * 2),
                  ],
                ),
              ),
      ),
    );
  }
}
