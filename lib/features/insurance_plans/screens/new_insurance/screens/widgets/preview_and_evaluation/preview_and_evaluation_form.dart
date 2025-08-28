import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/preview_and_evaluation/widgets/upload_vehicle_photos.dart';

import '../../../../../../../common/widgets/icons/category_icon.dart';
import '../../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../controllers/new_insurance_controllers/preview_and_evaluation_form_controller.dart';

class PreviewAndEvaluationForm extends StatelessWidget {
  const PreviewAndEvaluationForm({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PreviewAndEvaluationFormController());

    final List<Map<String, dynamic>> categories = [
      {
        'title': TTexts.uploadPhotosVideosTitle.tr,
        'icon': TIcons.uploadIcon,
        'page':  UploadVehiclePhotos(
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
              height: 1500,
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
