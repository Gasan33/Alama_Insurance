import 'package:alama/data/services/exporter.dart';
import 'package:alama/features/insurance_plans/controllers/new_insurance_controllers/new_insurance_form_controller.dart';
import 'package:alama/features/insurance_plans/models/new_insurance_models/insurance_step_model.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/kyc/kyc_form.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/preview_and_evaluation/preview_and_evaluation_form.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/quote_payment/quote_payment_form.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/vehicle_info/vehicle_info_form.dart';
import '../../../widgets/stepper_item.dart';

class NewInsuranceForm extends StatelessWidget {
  const NewInsuranceForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = NewInsuranceFormController.instance;

    final steps = [
      InsuranceStepModel(title: TTexts.kycFormTitle.tr, isLast: false),
      InsuranceStepModel(title: TTexts.vehicleDetailsTitle.tr, isLast: false),
      InsuranceStepModel(
        title: TTexts.previewAndEvaluationTitle.tr,
        isLast: false,
      ),
      InsuranceStepModel(title: TTexts.quoteAndPaymentTitle.tr, isLast: true),
    ];

    final pages = [
      KycForm(
        onContinuePressed: controller.nextPage,
        onBackPressed: controller.back,
      ),
      VehicleInfoForm(
        onContinuePressed: controller.nextPage,
        onBackPressed: controller.back,
      ),
      PreviewAndEvaluationForm(
        onContinuePressed: controller.nextPage,
        onBackPressed: controller.back,
      ),
      QuotePaymentForm(onPressed: controller.nextPage),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        controller.currentPageIndex.value = 0;
        controller.pageController.jumpToPage(0);
        Get.back();
      },
      child: Column(
        children: [
          /// Stepper Row
          Obx(
            () => Row(
              children: List.generate(steps.length, (i) {
                final step = steps[i];
                return StepperItem(
                  title: step.title,
                  index: i,
                  currentIndex: controller.currentPageIndex.value,
                  isLast: step.isLast,
                );
              }),
            ),
          ),

          /// PageView for Forms

          SizedBox(
            height: TDeviceUtils.getScreenHeight() * 0.68,
            width: double.infinity,
            child: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: controller.pageController,
              onPageChanged: controller.updatePageIndicator,
              children: pages,
            ),
          ),
        ],
      ),
    );
  }
}
