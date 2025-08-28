import 'package:alama/features/insurance_plans/screens/accident/screens/widgets/summary/widgets/incident_uploaded_attachments.dart';
import '../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../controllers/accident_controllers/accident_report_form_controller.dart';
import '../service_request_type/service_request_type.dart';

class Summary extends StatelessWidget {
  const Summary({super.key, this.onPressed, this.onBackPressed});

  final VoidCallback? onPressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = AccidentReportFormController.instance;
    final RxList<String> propertyImageList = <String>[
      TImage.crash1,
      TImage.crash2,
      TImage.crash3,
    ].obs;
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: TSizes.spaceBtwSections),
          SectionHeadingWithEditIcon(
            title: TTexts.incidentSummary.tr,
            onPressed: () => controller.goToPage(0),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          TRoundedContainer(
            width: double.infinity,
            padding: const EdgeInsets.all(TSizes.md),
            showBorder: false,
            child: Text(
              TTexts.dummyIncidentSummary.tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          SectionHeadingWithEditIcon(
            title: TTexts.uploadedAttachments.tr,
            onPressed: () => controller.goToPage(1),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          IncidentUploadedAttachments(images: propertyImageList),
          const SizedBox(height: TSizes.spaceBtwSections),
          SectionHeadingWithEditIcon(
            title: TTexts.selectedService.tr,
            onPressed: () => controller.goToPage(2),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          ServiceRequestTypeOptionCard(
            index: 0,
            selectedIndex: 0,
            title: TTexts.repairRequest.tr,
            onTap: () {},
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          PrimaryButton(
            loading: false.obs,
            title: TTexts.submitReport.tr,
            onPressed: onPressed,
            radius: 100,
            buttonBackgroundColor: TColors.primary,
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
          CustomOutLineButton(
            title: TTexts.backLabel.tr,
            onPressed: onBackPressed,
          ),
          const SizedBox(height: 200),
        ],
      ),
    );
  }
}
