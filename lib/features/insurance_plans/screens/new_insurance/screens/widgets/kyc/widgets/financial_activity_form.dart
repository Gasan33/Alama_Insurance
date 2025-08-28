import 'package:alama/common/widgets/text_fields/drop_down_field_with_title.dart';
import 'package:alama/utils/local_storage/user_local_db.dart';
import 'package:flutter/services.dart';
import '../../../../../../../../common/widgets/text_fields/masked_text_field.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/new_insurance_controllers/kyc_form_controller.dart';
import '../../../../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';

class FinancialActivityForm extends StatelessWidget {
  const FinancialActivityForm({super.key});

  void _saveToStorage(String fieldName, TextEditingController controller) {
    UserLocalDB().saveOneField(fieldName.toString(), controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final controller = KycFormController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MaskedTextField(
          controller: controller.activityNatureController,
          label: TTexts.natureOfActivity.tr,
            onChanged: (value) =>  _saveToStorage("sourceOfFunds", controller.activityNatureController)
        ),
        const SizedBox(height: TSizes.md),

        DropDownFieldWithTitle(
          label: TTexts.sourceOfClientFunds.tr,
          items: [
            ...NewInsuranceFormController.instance.allDropDownModels.value.moneySources.map(
                  (e) => Get.locale?.languageCode == "ar"
                  ? e.nameAr
                  : (e.nameEn ?? e.nameAr),
            ),
            TTexts.bankFinancing.tr,
            TTexts.privateSource.tr,
            TTexts.salary.tr,
            TTexts.investment.tr,
            TTexts.other.tr,
          ],
          validate: true,
          onChanged: (value) => controller.sourceOfFunds.value = value!,
        ),
        const SizedBox(height: TSizes.md),

        _buildCurrencyField(
          controller.expectedInstallmentAmountController,
          TTexts.expectedInstallmentAmount.tr,
          onChanged: (value) =>  UserLocalDB().saveOneField("expectedAnnualPremiumAmount", int.parse(controller.expectedInstallmentAmountController.text.trim()))
        ),
      ],
    );

  }

  Widget _buildCurrencyField(TextEditingController controller, String label, {required Function(String) onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Get.textTheme.bodyMedium),
        const SizedBox(height: TSizes.sm),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            prefixText: "\$ ",
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (value) =>
              TValidator.validatePositiveNumber(label, value),
          onChanged:onChanged
        ),
      ],
    );
  }
}
