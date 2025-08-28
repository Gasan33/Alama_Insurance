import 'package:alama/common/widgets/buttons/primary_button.dart';
import 'package:alama/common/widgets/layouts/yes_no_question.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/texts/dotted_rounded_border_title.dart';
import '../../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../../controllers/new_insurance_controllers/quote_and_payment_form_controller.dart';

class BillPaymentPage extends StatelessWidget {
  const BillPaymentPage({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = QuoteAndPaymentFormController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeadingWithEditIcon(
          title: TTexts.billPayment.tr,
          showEditButton: false,
        ),
        SizedBox(height: TSizes.spaceBtwItems),
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  dashPattern: const [2, 2],
                  strokeWidth: 1,
                  radius: Radius.circular(TSizes.md),
                  color: TColors.primary,
                ),
                child: TRoundedContainer(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: TSizes.defaultSpace,
                    horizontal: TSizes.md,
                  ),
                  backgroundColor: TColors.softGrey,
                  showBorder: false,
                  radius: TSizes.sm,
                  child: Center(
                    child: Text(
                      "HCi154g888W5ffp4",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: TColors.blue,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              ),

              /// Floating Title
              PositionedDirectional(
                top: -20,
                start: MediaQuery.of(context).size.width / 3,
                child: DottedRoundedBorderTitle(title: TTexts.billNumber.tr),
              ),
            ],
          ),
        ),
        SizedBox(height: TSizes.spaceBtwSections),
        YesNoQuestion(
          text: TTexts.hasPaid.tr,
          selectedIndex: controller.isPaidIndex,
          textStyle: Theme.of(context).textTheme.titleSmall,
        ),
        Obx(
          () => controller.isPaidIndex.value == 0
              ? Column(
                  children: [
                    Text(
                      TTexts.bankStatement.tr,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SizedBox(height: TSizes.spaceBtwSections),
                    GestureDetector(
                      onTap: () {
                        Get.bottomSheet(
                          UploadPhoto(
                            onCameraUpload: () async {
                              final photo =
                                  await THelperFunctions.uploadPicture(
                                    ImageSource.camera,
                                  );
                              if (photo != null) {
                                controller.isBillNumberFileImage.value = true;
                                controller.billNumberImage.value = photo;
                              } else {
                                THelperFunctions.showAlert(
                                  TTexts.imageNotTake.tr,
                                  "",
                                );
                              }
                            },
                            onGalleryUpload: () async {
                              final photo =
                                  await THelperFunctions.uploadPicture(
                                    ImageSource.gallery,
                                  );
                              if (photo != null) {
                                controller.isBillNumberFileImage.value = true;
                                controller.billNumberImage.value = photo;
                              } else {
                                THelperFunctions.showAlert(
                                  TTexts.imageNotTake.tr,
                                  "",
                                );
                              }
                            },
                          ),
                        );
                      },
                      child: SizedBox(
                        height: 200,
                        child: DottedBorder(
                          options: RoundedRectDottedBorderOptions(
                            color: TColors.primary,
                            dashPattern: const [2, 2],
                            strokeWidth: 1,
                            padding: EdgeInsets.zero,
                            radius: Radius.circular(TSizes.md),
                          ),
                          child: Obx(
                            () => controller.isBillNumberFileImage.value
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
                                            FileImage(
                                                  controller
                                                      .billNumberImage
                                                      .value!,
                                                )
                                                as ImageProvider,
                                      ),
                                    ),
                                  )
                                : Container(
                                    width: double.infinity,
                                    padding: EdgeInsetsDirectional.all(
                                      TSizes.md,
                                    ),
                                    decoration: BoxDecoration(
                                      color: TColors.softGrey,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(TSizes.md),
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          TIcons.billIcon,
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
                                            TTexts.uploadNationalNumberId.tr,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.labelMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: TSizes.spaceBtwSections),
                    PrimaryButton(
                      loading: false.obs,
                      buttonBackgroundColor: TColors.primary,
                      radius: 100,
                      onPressed: onPressed,
                      title: TTexts.sContinue.tr,
                    ),
                  ],
                )
              : SizedBox(
            width: double.infinity,
                child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      /// Image
                      Image.asset(
                        TImage.notAllowed,
                        width: THelperFunctions.screenWidth() * 0.6,
                      ),
                      const SizedBox(height: TSizes.spaceBtwSections),

                      /// Title & SubTitle
                      Text(
                        TTexts.mustPaidFirst.tr,
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: TSizes.spaceBtwItems),
                      Text(
                        TTexts.pleasePayFirst.tr,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
              ),
        ),
      ],
    );
  }
}
