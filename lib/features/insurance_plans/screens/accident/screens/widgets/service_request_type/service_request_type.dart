import 'package:alama/common/widgets/layouts/list_layout.dart';
import 'package:alama/common/widgets/texts/custom_radio_text_button.dart';
import '../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../controllers/accident_controllers/service_request_type_controller.dart';

class ServiceRequestType extends StatelessWidget {
  const ServiceRequestType({super.key, this.onContinuePressed, this.onBackPressed});

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ServiceRequestTypeController());

    final serviceOptions = [
      TTexts.repairRequest.tr,
      TTexts.cashCompensationRequest.tr,
      TTexts.replacementCarRequest.tr,
      TTexts.openClaim.tr,
      TTexts.towingRequest.tr,
      TTexts.directRepairRequest.tr,
    ];

    return SingleChildScrollView(
      child: Form(
        key: controller.serviceRequestTypeFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.spaceBtwItems),
             SectionHeadingWithEditIcon(
              title: TTexts.selectServiceTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
             ListLayout(
              itemCount: serviceOptions.length,
              physics: const NeverScrollableScrollPhysics(),
              separatorHeight: TSizes.spaceBtwSections,
              itemBuilder: (context, index) {
                final title = serviceOptions[index];
                return Obx(
                  ()=> ServiceRequestTypeOptionCard(
                    index: index,
                    selectedIndex: controller.selectedServiceIndex.value,
                    title: title,
                    onTap: () {
                      controller.selectedServiceIndex.value = index;
                      controller.selectedServiceTitle.value = title;
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            PrimaryButton(
              onPressed: onContinuePressed,
              title: TTexts.next.tr,
              radius: 100,
              buttonBackgroundColor: TColors.primary,
              loading: false.obs,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),

            CustomOutLineButton(
              title: TTexts.backLabel.tr,
              onPressed: onBackPressed,
            ),
            const SizedBox(height: 200),

          ],
        ),
      ),
    );
  }
}

class ServiceRequestTypeOptionCard extends StatelessWidget {
  const ServiceRequestTypeOptionCard({
    super.key,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
    required this.title,
  });

  final int index;
  final int selectedIndex;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: onTap,
      child: TRoundedContainer(
        // height: 64,
        width: double.infinity,
        padding: const EdgeInsets.all(TSizes.md),
        borderColor: isSelected ? TColors.primary : TColors.softGrey,
        child: CustomRadioButton(
          text: title,
          index: index,
          selectedIndex: selectedIndex,
        ),
      ),
    );
  }
}
