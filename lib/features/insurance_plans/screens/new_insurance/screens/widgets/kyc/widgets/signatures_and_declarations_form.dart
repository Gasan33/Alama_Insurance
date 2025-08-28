import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/user_local_db.dart';
import '../../../../../../controllers/new_insurance_controllers/kyc_form_controller.dart';

class SignaturesAndDeclarationsForm extends StatelessWidget {
  const SignaturesAndDeclarationsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = KycFormController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MaskedTextField(
          controller: controller.applicantNameController,
          label: TTexts.applicantName.tr,
          onChanged: (value) => UserLocalDB().saveOneField("fullName", value),
        ),
        const SizedBox(height: TSizes.md),

        MaskedTextField(
          controller: controller.customerCodeController,
          label: TTexts.customerCodeNumber.tr,
          onChanged: (value) => UserLocalDB().saveOneField("customerCode", value),
        ),
        const SizedBox(height: TSizes.lg),

        // Text(
        //   TTexts.insurancePreviousYears.tr,
        //   style: Theme.of(context).textTheme.bodyMedium,
        // ),
        // const SizedBox(height: TSizes.md),

        // _buildCheckbox(
        //   title: TTexts.idDocumentCopy.tr,
        //   value: controller.hasIdDocumentCopy,
        //   context: context,
        // ),
        // const SizedBox(height: TSizes.sm),

        // _buildCheckbox(
        //   title: TTexts.otherSupportingDocuments.tr,
        //   value: controller.hasOtherSupportingDocuments,
        //   context: context,
        // ),
        const SizedBox(height: TSizes.spaceBtwSections),

        // Text(
        //   TTexts.agentSignature.tr,
        //   style: Theme.of(context).textTheme.bodyMedium,
        // ),
        // const SizedBox(height: TSizes.md),
        //
        // Signature(
        //   controller: controller.applicantSignatureController,
        //   height: 300,
        //   backgroundColor: Colors.grey[300]!,
        // ),
      ],
    );

  }

  // Widget _buildCheckbox({
  //   required String title,
  //   required RxBool value,
  //   required BuildContext context,
  // }) {
  //   return Obx(
  //         () => HorizontalCheckBoxText(
  //       title: title,
  //       value: value.value,
  //       onChanged: (val) => value.value = val ?? false,
  //       textStyle: Theme.of(context).textTheme.bodyMedium,
  //     ),
  //   );
  // }
}
