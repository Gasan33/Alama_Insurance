import 'package:alama/common/widgets/layouts/grid_layout.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../../common/widgets/images/upload_field.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/images/video_player_widget.dart';
import '../../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';
import '../../../../../../controllers/new_insurance_controllers/preview_and_evaluation_form_controller.dart';

class UploadVehiclePhotos extends StatelessWidget {
  const UploadVehiclePhotos({
    super.key,
    this.onContinuePressed,
    this.onBackPressed,
  });

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {

    final controller = PreviewAndEvaluationFormController.instance;
    return Column(
      children: [
        SectionHeadingWithEditIcon(
          title: TTexts.takeVehiclePhotosTitle.tr,
          showEditButton: false,
        ),
        const SizedBox(height: TSizes.defaultSpace),
        TGridLayout(
          itemCount: controller.titles.length,
          crossAxisCount: 2,
          mainAxisExtent: 200,
          itemBuilder: (_, index) =>
              UploadField(
                title: controller.titles[index],
                iconPath: TIcons.uploadImageIcon,
                isFileSelected: controller.isFileImage[index],
                file: controller.fileImages[index],
                height: 160,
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
                errorText: controller.imagesErrorText[index],
                validator: (file) {
                  if (file == null) {
                    return Get.locale == arabic
                        ? "يرجى تحميل ${controller.titles[index]}"
                        : "Please upload the ${controller.titles[index]}";
                  }
                  return null;
                },
              ),
        ),
        SizedBox(height: TSizes.md),
        GestureDetector(
          onTap: () {
            Get.bottomSheet(
              UploadPhoto(
                onCameraUpload: () async {
                  final video = await THelperFunctions.uploadVideo(
                    ImageSource.camera,
                  );
                  if (video != null) {
                    controller.isVehicleVideoFile.value =
                        true; // maybe rename this to isFileMedia
                    controller.vehicleVideoFile.value = video;
                  } else {
                    THelperFunctions.showAlert(TTexts.videoNotRecorded.tr, "");
                  }
                },
              ),
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox
                (
                height: 200,
                child: Obx(
                    ()=> DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      color:controller.videoErrorText.value.isNotEmpty?TColors.red: TColors.primary,
                      dashPattern: const [2, 2],
                      strokeWidth: 1,
                      padding: EdgeInsets.zero,
                      radius: Radius.circular(TSizes.md),
                    ),
                    child: Obx(
                      () => controller.isVehicleVideoFile.value
                          ? Padding(
                              padding: const EdgeInsets.all(TSizes.xs),
                              child: ClipRRect(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(TSizes.md),
                                ),
                                child: VideoPlayerWidget(

                                  file: controller.vehicleVideoFile.value!,

                                ),
                              ),
                            )
                          : Container(
                              width: double.infinity,
                              padding: EdgeInsetsDirectional.all(TSizes.md),
                              decoration: BoxDecoration(
                                color: TColors.secondary,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(TSizes.md),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    TIcons.uploadVideoIcon, // Change to a video icon
                                    height: 56,
                                    width: 56,
                                    fit: BoxFit.contain,
                                    colorFilter: ColorFilter.mode(
                                      controller.videoErrorText.value.isNotEmpty?TColors.red: TColors.grey,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(height: TSizes.md),
                                  Center(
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
                  ),
                ),
              ),
              SizedBox(height: 6),
              Obx(() {
                return controller.videoErrorText.value.isNotEmpty
                    ? Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    controller.videoErrorText.value,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(color: TColors.red),
                  ),
                )
                    : const SizedBox.shrink();
              }),
            ],
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),

        PrimaryButton(
          onPressed: onContinuePressed,
          title: TTexts.next.tr,
          radius: 100,
          buttonBackgroundColor: TColors.primary,
          loading: NewInsuranceFormController.instance.buttonLoading,
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        CustomOutLineButton(
          title: TTexts.backLabel.tr,
          onPressed: onBackPressed,
        ),
      ],
    );
  }
}
