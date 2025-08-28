
import '../../../../../../../common/widgets/icons/category_icon.dart';
import '../../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../controllers/renew_insurance_controllers/renew_preview_and_evaluation_form_controller.dart';
import 'widgets/renew_upload_vehicle_photos.dart';

class RenewPreviewAndEvaluationForm extends StatelessWidget {
  const RenewPreviewAndEvaluationForm({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RenewPreviewAndEvaluationFormController());

    final List<Map<String, dynamic>> categories = [
      {
        'title': TTexts.uploadPhotosVideosTitle.tr,
        'icon': TIcons.uploadIcon,
        'page':  RenewUploadVehiclePhotos(
          onContinuePressed: onContinuePressed,
          onBackPressed: onBackPressed,
        ),
      },
    ];

    return SingleChildScrollView(
      child: Form(
        key: controller.previewAndEvaluationFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.defaultSpace),

             SectionHeadingWithEditIcon(
              title: TTexts.previewMethodTitle.tr,
              showEditButton: false,
            ),

            const SizedBox(height: TSizes.defaultSpace),

            // Category selector
            SizedBox(
              height: 110,
              child: Center(
                child: ListLayout(
                  physics: const AlwaysScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  separatorWidth: TSizes.defaultSpace,
                  itemCount: categories.length,
                  itemBuilder: (_, index) => Obx(
                        () => CategoryIconButton(
                      index: index,
                      isMultiple: false,
                      selectedIndex: controller.selectCategoryOption.value,
                      icon: categories[index]['icon'],
                      category: categories[index]['title'],
                      onPressed: () {
                        controller.selectCategoryOption.value = index;
                        controller.updatePageIndicator(index);
                      },
                    ),
                  ),
                ),
              ),
            ),

            // PageView for details
            SizedBox(
              height: 1000,
              width: double.infinity,
              child: PageView(
                controller: controller.pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: controller.updatePageIndicator,
                children: categories.map((e) => e['page'] as Widget).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
