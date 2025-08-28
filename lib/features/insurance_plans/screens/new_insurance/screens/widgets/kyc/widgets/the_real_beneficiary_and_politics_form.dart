import 'package:alama/common/widgets/layouts/yes_no_question.dart';
import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/user_local_db.dart';
import '../../../../../../controllers/new_insurance_controllers/kyc_form_controller.dart';

class TheRealBeneficiaryAndPoliticsForm extends StatelessWidget {
  const TheRealBeneficiaryAndPoliticsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = KycFormController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        YesNoQuestion(
          text: TTexts.realBeneficiary.tr,
          selectedIndex: controller.realBeneficiaryIndex,
          saveKey:"isInsuranceBeneficiary",
          onPressed: ()=>UserLocalDB().saveOneField("isInsuranceBeneficiary",controller.realBeneficiaryIndex.value==0? true:false),
        ),
        const SizedBox(height: TSizes.md),

        YesNoQuestion(
          text: TTexts.politicalPosition.tr,
          selectedIndex: controller.politicalPositionIndex,
          saveKey:"hasFirstDegreeRelativeGovJob",
          onPressed: ()=>UserLocalDB().saveOneField("hasFirstDegreeRelativeGovJob",controller.politicalPositionIndex.value==0? true:false),

        ),
        const SizedBox(height: TSizes.md),

        Obx(
              () => AnimatedContainer(
            width: TDeviceUtils.getScreenWidth(context),
            height: controller.politicalPositionIndex.value == 0 ? 100 : 0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            child: controller.politicalPositionIndex.value == 0
                ? SingleChildScrollView(
                  child: MaskedTextField(
                                controller: controller.politicalPositionDescriptionController,
                                label: TTexts.specifyPosition.tr,
                                onChanged: (value) => UserLocalDB().saveOneField("selectPosition", value),
                              ),
                )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );

  }
}
