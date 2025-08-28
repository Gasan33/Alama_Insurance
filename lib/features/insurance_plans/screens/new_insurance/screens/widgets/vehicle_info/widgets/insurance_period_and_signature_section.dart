import 'package:alama/common/widgets/icons/circular_icon.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import 'package:alama/utils/local_storage/insurance_local_db.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:signature/signature.dart';
import '../../../../../../../../common/widgets/text_fields/date_picker_field.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../../authentication/screens/signup/widgets/terms_and_conditions_check_box.dart';
import '../../../../../../controllers/new_insurance_controllers/vehicle_info_controller.dart';

class InsurancePeriodAndSignatureSection extends StatelessWidget {
  const InsurancePeriodAndSignatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = VehicleInfoController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TTexts.insurancePeriod.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),

        /// From - To Dates
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: DatePickerField(
                controller: controller.insuranceFromDateController,
                label: TTexts.fromYear.tr,

                onChanged: (value) =>
                    InsuranceInfoLocalDb().saveOneField("insuranceStartDate", value),
                onPressed: (){
                  InsuranceInfoLocalDb().saveOneField("insuranceStartDate", controller.insuranceFromDateController.text);
                  Get.back();

                },
              ),
            ),
            const SizedBox(width: TSizes.md),
            Expanded(
              child: DatePickerField(
                controller: controller.insuranceToDateController,
                label: TTexts.toYear.tr,
                onChanged: (value) =>
                    InsuranceInfoLocalDb().saveOneField("insuranceEndDate", value),
                onPressed: (){
                  InsuranceInfoLocalDb().saveOneField("insuranceEndDate", controller.insuranceToDateController.text);
                  Get.back();
                },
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
        Text(
          TTexts.applicantName.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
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
          enablePastDates: false,
          label: TTexts.submissionDate.tr,
          controller: controller.submissionDateController,
          onPressed: (){
            InsuranceInfoLocalDb().saveOneField("submissionDate", controller.submissionDateController.text);
            Get.back();
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        /// Applicant Signature
        Text(
          TTexts.applicantSignature.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),
        Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(TSizes.md),
              child: Obx(
              ()=> DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    color: controller.signatureIsEmpty.value
                        ? TColors.red
                        : TColors.primary,
                    dashPattern: const [2, 2],
                    strokeWidth: 1,
                    radius: Radius.circular(TSizes.md),
                    padding: const EdgeInsets.all(TSizes.xs),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(TSizes.md),
                    child: Signature(
                      controller: controller.applicantSignatureController,
                      height: 200,
                      backgroundColor: Colors.grey[300]!,
                    ),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 0,
              end: 0,
              child: TCircularIcon(
                icon: TIcons.clearIcon.tr,
                color: Colors.red,
                onPressed: () =>
                    controller.applicantSignatureController.clear(),
              ),
            ),
          ],
        ),
        Obx(
        ()=> controller.signatureIsEmpty.value? Text(
            TTexts.applicantSignature.tr,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: TColors.red),
          ):const SizedBox(),
        ),
      ],
    );
  }
}
