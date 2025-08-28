import 'package:alama/common/widgets/layouts/grid_layout.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/images/video_player_widget.dart';
import '../../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_preview_and_evaluation_form_controller.dart';

class RenewUploadVehiclePhotos extends StatelessWidget {
  const RenewUploadVehiclePhotos({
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
    final controller = RenewPreviewAndEvaluationFormController.instance;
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
          child: DottedBorder(
            options: RoundedRectDottedBorderOptions(
              color: TColors.primary,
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
                        color: TColors.softGrey,
                        borderRadius: BorderRadius.all(
                          Radius.circular(TSizes.md),
                        ),
                      ),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            TIcons.uploadVideoIcon, // Change to a video icon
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
      ],
    );
  }
}
