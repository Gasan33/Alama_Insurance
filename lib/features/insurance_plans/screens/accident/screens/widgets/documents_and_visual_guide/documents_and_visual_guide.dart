import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../utils/constants/colors.dart';
import '../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../../../utils/constants/sizes.dart';
import '../../../../../../../utils/constants/text_strings.dart';
import '../../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../controllers/accident_controllers/document_and_visual_guide_controller.dart';
import 'widgets/upload_vehicle_photos.dart';

class DocumentsAndVisualGuide extends StatelessWidget {
  const DocumentsAndVisualGuide({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DocumentAndVisualGuideController());

    return SingleChildScrollView(
      child: Form(
        key: controller.documentAndVisualGuideFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.spaceBtwItems),
             SectionHeadingWithEditIcon(
              title: TTexts.documentsAndVisualGuideTitle.tr,
              showEditButton: false,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),

            _buildUploadTile(
              context,
              title: TTexts.uploadDrivingLicense.tr,
              controller: controller,
              index: 0,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            _buildUploadTile(
              context,
              title: TTexts.uploadVehicleForm.tr,
              controller: controller,
              index: 1,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            _buildUploadTile(
              context,
              title: TTexts.uploadInsurancePhoto.tr,
              controller: controller,
              index: 2,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            _buildUploadTile(
              context,
              title: TTexts.uploadPoliceReport.tr,
              controller: controller,
              index: 3,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            UploadVehiclePhotos(
              onContinuePressed: onContinuePressed,
              onBackPressed: onBackPressed,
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

  Widget _buildUploadTile(
      BuildContext context, {
        required String title,
        required DocumentAndVisualGuideController controller,
        required int index,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        GestureDetector(
          onTap: () => _pickFile(controller, index),
          child: DottedBorder(
            options: RoundedRectDottedBorderOptions(
              color: TColors.primary,
              dashPattern: const [2, 2],
              strokeWidth: 1,
              padding: EdgeInsets.zero,
              radius: Radius.circular(TSizes.md),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(TSizes.md),
              decoration: BoxDecoration(
                color: TColors.softGrey,
                borderRadius: BorderRadius.circular(TSizes.md),
              ),
              child: Column(
                children: [
                  SvgPicture.asset(
                    TIcons.uploadIcon,
                    height: 48,
                    width: 48,
                    fit: BoxFit.contain,
                    colorFilter:
                    const ColorFilter.mode(TColors.grey, BlendMode.srcIn),
                  ),
                  const SizedBox(height: TSizes.md),
                  Center(
                    child: Text(
                      TTexts.tapToSelectFile.tr,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: TSizes.sm),
        Obx(() {
          final file = controller.fileDocuments[index].value;
          if (file != null) {
            return Text(
              "${TTexts.selectedFilePrefix.tr} ${file.path.split('/').last}",
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.green),
            );
          }
          return const SizedBox();
        }),
      ],
    );
  }

  void _pickFile(DocumentAndVisualGuideController controller, int index) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'png', 'jpg'],
    );

    if (result != null && result.files.single.path != null) {
      controller.fileDocuments[index].value = File(result.files.single.path!);
      controller.isFileSelected[index].value = true;
    } else {
      THelperFunctions.showAlert(
        TTexts.noFileSelectedTitle.tr,
        TTexts.noFileSelectedSubtitle.tr,
      );
    }
  }
}
