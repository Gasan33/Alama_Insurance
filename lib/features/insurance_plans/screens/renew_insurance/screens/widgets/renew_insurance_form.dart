import 'package:alama/data/services/exporter.dart';
import '../../../../controllers/renew_insurance_controllers/renew_insurance_form_controller.dart';
import '../../../../models/new_insurance_models/insurance_step_model.dart';
import '../../../widgets/stepper_item.dart';
import 'renew_preview_and_evaluation/renew_preview_and_evaluation_form.dart';
import 'renew_quote_payment/renew_quote_payment_form.dart';
import 'renew_vehicle_info/renew_vehicle_info_form.dart';

class RenewInsuranceForm extends StatelessWidget {
  const RenewInsuranceForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RenewInsuranceFormController.instance;

    final List<InsuranceStepModel> steps = [
      InsuranceStepModel(title: TTexts.vehicleDetailsTitle.tr, isLast: false),
      InsuranceStepModel(
        title: TTexts.previewAndEvaluationTitle.tr,
        isLast: false,
      ),
      InsuranceStepModel(title: TTexts.quoteAndPaymentTitle.tr, isLast: true),
    ];

    final pages = [
      RenewVehicleInfoForm(
        onContinuePressed: () => controller.nextPage(),
        onBackPressed: () => Get.back(),
      ),
      RenewPreviewAndEvaluationForm(
        onContinuePressed: () => controller.nextPage(),
        onBackPressed: () => controller.back(),
      ),
      RenewQuotePaymentForm(
        onPressed: () => controller.nextPage(),
      ),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        controller.currentPageIndex.value = 0;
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
