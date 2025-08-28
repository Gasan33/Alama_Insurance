import 'package:alama/utils/local_storage/storage_utility.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../common/styles/shimmer.dart';
import '../../../../../../common/widgets/images/circular_image.dart';
import '../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../data/services/exporter.dart';
import '../../../../../../utils/constants/icons_strings.dart';
import '../../../../controllers/profile_controller.dart';

class ProfilePic extends StatelessWidget {
  const ProfilePic({
    super.key,
    this.showCameraIcon = true,
    this.size = 115,
    this.borderColor = TColors.primary,
  });

  final bool showCameraIcon;
  final double size;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final controller = ProfileController.instance;
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          /// user pic with dotted border
          Stack(
            children: [
              Obx(
                () =>controller.loading.value?TSimmerEffect(
                  width: size,
                  height: size,
                  radius: 100,
                ): TCircularImage(
                  image: TImage.user,
                  imageFile: controller.profileImage.value,
                  isFile: controller.isProfileImage.value == true,
                  isSvg: controller.isProfileImage.value == false,
                  height: size,
                  width: size,
                )
              ),
              DottedBorder(
                options: CircularDottedBorderOptions(
                  color: borderColor,
                  dashPattern: const [4, 4],
                  strokeWidth: 2,
                ),

                //borderPadding: const EdgeInsets.all(1),
                child: const SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ],
          ),

          /// Camera Icon
          showCameraIcon
              ? Positioned(
                  right: 0,
                  bottom: 0,
                  child: SizedBox(
                    height: TSizes.xl,
                    width: TSizes.xl,
                    child: FloatingActionButton(
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),

                        //side: const BorderSide(color: Colors.white),
                      ),
                      backgroundColor: TColors.secondary,

                      onPressed: () => Get.bottomSheet(
                        UploadPhoto(
                          onCameraUpload: () async {
                            final photo = await THelperFunctions.uploadPicture(
                              ImageSource.camera,
                            );
                            if (photo != null) {
                              controller.isProfileImage.value = true;
                              controller.profileImage.value = photo;
                              TLocalStorage().saveData("PROFILE_PIC", photo.path);
                            } else {
                              THelperFunctions.showAlert(
                                TTexts.imageNotTake.tr,
                                "",
                              );
                            }
                          },
                          onGalleryUpload: () async {
                            final photo = await THelperFunctions.uploadPicture(
                              ImageSource.gallery,
                            );
                            if (photo != null) {
                              controller.isProfileImage.value = true;
                              controller.profileImage.value = photo;
                              TLocalStorage().saveData("PROFILE_PIC", photo.path);
                            } else {
                              THelperFunctions.showAlert(
                                TTexts.imageNotSelect.tr,
                                "",
                              );
                            }
                          },
                        ),
                      ),

                      /// camera Icon
                      child: SvgPicture.asset(TIcons.cameraIcon,height: TSizes.md,width: TSizes.md,colorFilter: ColorFilter.mode(TColors.primary, BlendMode.srcIn),),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
