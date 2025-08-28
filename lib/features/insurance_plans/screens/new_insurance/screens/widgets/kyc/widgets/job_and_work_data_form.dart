import 'package:alama/common/widgets/text_fields/number_field.dart';
import 'package:alama/common/widgets/text_fields/phone_input_field.dart';
import '../../../../../../../../common/widgets/text_fields/masked_text_field.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/user_local_db.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/new_insurance_controllers/kyc_form_controller.dart';

class JobAndWorkDataForm extends StatelessWidget {
  const JobAndWorkDataForm({super.key});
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
          controller: controller.professionController,
          label: TTexts.profession.tr,
            onChanged: (value) =>  _saveToStorage("profession", controller.professionController)
        ),
        const SizedBox(height: TSizes.sm),
        MaskedTextField(
          controller: controller.positionController,
          label: TTexts.position.tr,
            onChanged: (value) =>  _saveToStorage("jobTitle", controller.positionController)
        ),
        const SizedBox(height: TSizes.sm),
        NumberField(
          controller: controller.yearsInJobController,
          label: TTexts.yearsInJob.tr,
            onChanged: (value) =>value==""?null:  UserLocalDB().saveOneField("yearsOfExperience", int.parse(controller.yearsInJobController.text.trim()))
        ),
        const SizedBox(height: TSizes.sm),
        MaskedTextField(
          controller: controller.employerNameController,
          label: TTexts.employerName.tr,
            onChanged: (value) =>  _saveToStorage("employerName", controller.employerNameController)
        ),
        const SizedBox(height: TSizes.sm),
        MaskedTextField(
          controller: controller.employerAddressController,
          label: TTexts.employerAddress.tr,
            onChanged: (value) =>  _saveToStorage("employerAddress", controller.employerAddressController)
        ),
        const SizedBox(height: TSizes.sm),
        Text(
          TTexts.employerPhoneNumber.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),
        PhoneInputField(
          controller: controller.employerPhoneController,
          selectedCountryCode: controller.countryCode2,
          onCountryPicked: (picked) {

            debugPrint("Country picked: ${picked.dialCode}");
          },
          onChanged: (value) =>  _saveToStorage("employerPhone", controller.employerPhoneController)
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        Text(
          TTexts.employerEmail.tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.employerEmailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: TTexts.employerEmail.tr,
            hintText: TTexts.enterEmployerEmail.tr,
          ),
          onChanged: (value) =>  _saveToStorage("employerEmail", controller.employerEmailController),
          textInputAction: TextInputAction.next,
          validator: TValidator.validateEmail,
        ),
      ],
    );
  }
}
