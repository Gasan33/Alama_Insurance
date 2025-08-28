import 'package:alama/data/services/exporter.dart';
import 'package:alama/features/insurance_plans/controllers/accident_controllers/accident_report_form_controller.dart';
import 'package:alama/features/insurance_plans/models/new_insurance_models/insurance_step_model.dart';
import 'package:alama/features/insurance_plans/screens/accident/screens/widgets/accident_info/accident_info.dart';
import 'package:alama/features/insurance_plans/screens/accident/screens/widgets/documents_and_visual_guide/documents_and_visual_guide.dart';
import 'package:alama/features/insurance_plans/screens/accident/screens/widgets/service_request_type/service_request_type.dart';
import 'package:alama/features/insurance_plans/screens/accident/screens/widgets/summary/summary.dart';
import '../../../widgets/stepper_item.dart';

class AccidentReportForm extends StatelessWidget {
  const AccidentReportForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AccidentReportFormController.instance;

    final List<InsuranceStepModel> steps = [
      InsuranceStepModel(title: TTexts.accidentInfoTitle.tr, isLast: false),
      InsuranceStepModel(title: TTexts.documentsAndGuideTitle.tr, isLast: false),
      InsuranceStepModel(title: TTexts.requestTypeTitle.tr, isLast: false),
      InsuranceStepModel(title: TTexts.confirmReportTitle.tr, isLast: true),
    ];

    final pages = [
      AccidentInfo(
        onContinuePressed: () => controller.nextPage(),
        onBackPressed: () => controller.back(),
      ),
      // PersonalInfoForm(onNext: () => controller.nextPage()),
      DocumentsAndVisualGuide(
        onContinuePressed: () => controller.nextPage(),
        onBackPressed: () => controller.back(),
      ),
      ServiceRequestType(
        onContinuePressed: () => controller.nextPage(),
        onBackPressed: () => controller.back(),
      ),
      Summary(
        onPressed: () => controller.nextPage(),

        // controller.currentPageIndex.value = 0;
        // Get.back();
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
