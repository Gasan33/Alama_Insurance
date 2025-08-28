import 'package:alama/features/insurance_plans/controllers/new_insurance_controllers/kyc_form_controller.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/kyc/widgets/job_and_work_data_form.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/kyc/widgets/personal_data_form.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/kyc/widgets/the_real_beneficiary_and_politics_form.dart';

import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';
import 'widgets/financial_activity_form.dart';
import 'widgets/signatures_and_declarations_form.dart';

class KycForm extends StatelessWidget {
  const KycForm({super.key, this.onContinuePressed, this.onBackPressed});
  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(KycFormController());

    return SingleChildScrollView(
      child: Obx(
        ()=>controller.loading.value?CircularProgressIndicator(): Form(
          key: controller.kycFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: TSizes.defaultSpace),

              SectionHeadingWithEditIcon(
                title: TTexts.personalData.tr,
                showEditButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              PersonalDataForm(),
              const SizedBox(height: TSizes.spaceBtwSections),

              SectionHeadingWithEditIcon(
                title: TTexts.jobAndWorkData.tr,
                showEditButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              JobAndWorkDataForm(),
              const SizedBox(height: TSizes.spaceBtwSections),

              SectionHeadingWithEditIcon(
                title: TTexts.financialActivity.tr,
                showEditButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              FinancialActivityForm(),
              const SizedBox(height: TSizes.spaceBtwSections),

              SectionHeadingWithEditIcon(
                title: TTexts.realBeneficiaryAndPolitics.tr,
                showEditButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              TheRealBeneficiaryAndPoliticsForm(),
              const SizedBox(height: TSizes.spaceBtwSections),

              SectionHeadingWithEditIcon(
                title: TTexts.signaturesAndDeclarations.tr,
                showEditButton: false,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              SignaturesAndDeclarationsForm(),
              const SizedBox(height: TSizes.spaceBtwItems),

              PrimaryButton(
                onPressed: onContinuePressed,
                title: TTexts.next.tr,
                radius: 100,
                buttonBackgroundColor: TColors.primary,
                loading: NewInsuranceFormController.instance.buttonLoading,
              ),
              const SizedBox(height: TSizes.defaultSpace*2),

              // CustomOutLineButton(
              //   title: TTexts.backLabel.tr,
              //   onPressed: onBackPressed,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
