import 'package:alama/common/widgets/layouts/grid_layout.dart';
import 'package:alama/features/insurance_plans/controllers/accident_controllers/document_and_visual_guide_controller.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../../data/services/exporter.dart';

class UploadVehiclePhotos extends StatelessWidget {
  const UploadVehiclePhotos({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final titles = [
      TTexts.rightSidePhoto.tr,
      TTexts.leftSidePhoto.tr,
      TTexts.frontPhoto.tr,
      TTexts.backPhoto.tr,
      TTexts.insidePhoto.tr,
      TTexts.enginPhoto.tr,
    ];
    final controller = DocumentAndVisualGuideController.instance;
    return Column(
      children: [
        SectionHeadingWithEditIcon(
          title: TTexts.takeVehiclePhotosTitle.tr,
          showEditButton: false,
        ),
        const SizedBox(height: TSizes.defaultSpace),
        TGridLayout(
          itemCount: titles.length,
          crossAxisCount: 2,
          mainAxisExtent: 160,
          itemBuilder: (_, index) => GestureDetector(
            onTap: () {
              Get.bottomSheet(
                UploadPhoto(
                  onCameraUpload: () async {
                    final photo = await THelperFunctions.uploadPicture(
                      ImageSource.camera,
                    );
                    if (photo != null) {
                      controller.isFileImage[index].value = true;
                      controller.fileImages[index].value = photo;
                    } else {
                      THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                    }
                  },
                ),
              );
            },
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                color: TColors.primary,
                dashPattern: const [2, 2],
                strokeWidth: 1,
                padding: EdgeInsets.zero,
                radius: Radius.circular(TSizes.md),
              ),
              child: Obx(
                () => controller.isFileImage[index].value
                    ? Padding(
                      padding: const EdgeInsets.all(TSizes.xs),
                      child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.all(
                            Radius.circular(TSizes.md),
                          ),
                          child: Image(
                            fit: BoxFit.fill,
                            width: double.infinity,

                            image:
                                FileImage(controller.fileImages[index].value!)
                                    as ImageProvider,
                          ),
                        ),
                    )
                    : Container(
                        width: double.infinity,
                        padding: EdgeInsetsDirectional.all(TSizes.md),
                        decoration: BoxDecoration(
                          color: TColors.softGrey,
                          borderRadius: BorderRadius.all(
                            Radius.circular(TSizes.md),
                          ),
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                              TIcons.uploadImageIcon,
                              height: 56,
                              width: 56,
                              fit: BoxFit.contain,
                              colorFilter: ColorFilter.mode(
                                TColors.grey,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(height: TSizes.md),
                            Center(
                              child: Text(
                                textAlign: TextAlign.center,
                                titles[index],
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        ),
        SizedBox(height: TSizes.md),
        DottedBorder(
          options: RoundedRectDottedBorderOptions(
            color: TColors.primary,
            dashPattern: const [2, 2],
            strokeWidth: 1,
            padding: EdgeInsets.zero,
            radius: Radius.circular(TSizes.md),
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsetsDirectional.all(TSizes.md),
            decoration: BoxDecoration(
              color: TColors.softGrey,
              borderRadius: BorderRadius.all(Radius.circular(TSizes.md)),
            ),
            child: Column(
              children: [
                SvgPicture.asset(
                  TIcons.uploadVideoIcon,
                  height: 56,
                  width: 56,
                  fit: BoxFit.contain,
                  colorFilter: ColorFilter.mode(TColors.grey, BlendMode.srcIn),
                ),
                SizedBox(height: TSizes.md),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: TSizes.defaultSpace,
                  ),
                  child: Text(
                    textAlign: TextAlign.center,
                    TTexts.vehicleVideo.tr,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              ],
            ),
          ),
        ),

      ],
    );
  }
}
