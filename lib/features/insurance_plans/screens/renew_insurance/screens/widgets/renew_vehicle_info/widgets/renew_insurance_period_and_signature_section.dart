import 'package:signature/signature.dart';
import '../../../../../../../../common/widgets/text_fields/date_picker_field.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../../authentication/screens/signup/widgets/terms_and_conditions_check_box.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_vehicle_info_controller.dart';

class RenewInsurancePeriodAndSignatureSection extends StatelessWidget {
  const RenewInsurancePeriodAndSignatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RenewVehicleInfoController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(TTexts.insurancePeriod.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),

        /// From - To Dates
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: DatePickerField(
                controller: controller.insuranceFromDateController,
                label: TTexts.fromYear.tr,
              ),
            ),
            const SizedBox(width: TSizes.md),
            Expanded(
              child: DatePickerField(
                controller: controller.insuranceToDateController,
                label: TTexts.toYear.tr,
              ),
            ),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        /// Terms & Conditions
        TTermsAndConditionCheckBox(
          onTap: () =>
          controller.privacyPolicy.value = !controller.privacyPolicy.value,
          value: controller.privacyPolicy,
          onChanged: (value) => controller.privacyPolicy.value = value!,
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        /// Applicant Name
        Text(TTexts.applicantName.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.applicantNameController,
          decoration: InputDecoration(labelText: TTexts.applicantName.tr),
          validator: (value) =>
              TValidator.validateEmptyText(TTexts.applicantName.tr, value),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        /// Submission Date
        DatePickerField(
          label: TTexts.submissionDate.tr,
          controller: controller.submissionDateController,
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        /// Agent Signature
        // Text(TTexts.agentSignature.tr, style: Theme.of(context).textTheme.bodyMedium),
        // const SizedBox(height: TSizes.md),
        // Signature(
        //   controller: controller.agentSignatureController,
        //   height: 300,
        //   backgroundColor: Colors.grey[300]!,
        // ),
        // const SizedBox(height: TSizes.spaceBtwSections),

        /// Applicant Signature
        Text(TTexts.applicantSignature.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        ClipRRect(
          borderRadius: BorderRadius.circular(TSizes.md),
          child: Signature(
            controller: controller.applicantSignatureController,

            height: 200,
            backgroundColor: Colors.grey[300]!,
          ),
        ),
      ],
    );
  }

}
