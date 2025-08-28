import 'package:alama/common/widgets/buttons/primary_button.dart';
import 'package:alama/common/widgets/layouts/yes_no_question.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../../../../common/widgets/text_fields/drop_down_field_with_title.dart';
import '../../../../../../../common/widgets/text_fields/masked_text_field.dart';
import '../../../../../../../common/widgets/text_fields/number_field.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../../../utils/popups/general_popups/calender_popup.dart';
import '../../../../../../../utils/validators/validation.dart';
import '../../../../../controllers/accident_controllers/accident_info_form_controller.dart';
import 'widgets/map_screen.dart';

class AccidentInfo extends StatelessWidget {
  const AccidentInfo({super.key, this.onContinuePressed, this.onBackPressed});

  final VoidCallback? onContinuePressed, onBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AccidentInfoFormController());

    return SingleChildScrollView(
      child: Form(
        key: controller.accidentInfoFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.spaceBtwItems),

            SectionHeadingWithEditIcon(
              title: TTexts.accidentInfoTitle.tr,
              showEditButton: false,
            ),

            const SizedBox(height: TSizes.spaceBtwItems),

            // Date
            Text(
              TTexts.accidentDateTitle.tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: TSizes.md),
            TextFormField(
              controller: controller.accidentDateController,
              decoration: InputDecoration(labelText: TTexts.accidentDateLabel.tr),
              keyboardType: TextInputType.datetime,
              readOnly: true,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => CalenderPopUpForm(
                    title: TTexts.selectDateTitle,
                    subTitle: TTexts.accidentDateSubTitle.tr,
                    buttonText: TTexts.sContinue.tr,
                  ),
                );
              },
              validator: (value) =>
                  TValidator.validateEmptyText(TTexts.accidentDateTitle.tr, value),
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            // Time
            Text(
              TTexts.accidentTimeTitle.tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: TSizes.md),
            TextFormField(
              controller: controller.timeOfAccidentController,
              decoration: InputDecoration(
                labelText: TTexts.accidentTimeLabel.tr,
              ),
              readOnly: true,
              onTap: () async {
                final TimeOfDay? pickedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (pickedTime != null && context.mounted) {
                  controller.timeOfAccidentController.text = pickedTime.format(context);
                }
              },
              validator: (value) =>
                  TValidator.validateEmptyText(TTexts.accidentTimeTitle.tr, value),
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            // Location field
            MaskedTextField(
              controller: controller.accidentLocationController,
              label: TTexts.accidentLocationLabel.tr,
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            // Map
            TRoundedContainer(
              height: 200,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(TSizes.md),
                ),
                child: GoogleMap(
                  liteModeEnabled: true,
                  mapToolbarEnabled: false,
                  markers: {
                    const Marker(
                      markerId: MarkerId("Accident Location"),
                      position: LatLng(25.276987, 55.296249),
                    ),
                  },
                  onTap: (latLng) => Get.to(() => const MapScreen()),
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(25.276987, 55.296249),
                    zoom: 10,
                  ),
                ),
              ),
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            // Type of Accident
            DropDownFieldWithTitle(
              items: [
                TTexts.accidentTypeCollision.tr,
                TTexts.accidentTypeRollover.tr,
                TTexts.accidentTypeFire.tr,
                TTexts.accidentTypeTheft.tr,
                TTexts.accidentTypeGlassDamage.tr,
                TTexts.accidentTypeScratches.tr,
                TTexts.accidentTypeThirdParty.tr,
                TTexts.accidentTypeFlood.tr,
                TTexts.accidentTypeParkingLot.tr,
                TTexts.accidentTypeOther.tr,
              ],
              label: TTexts.accidentTypeLabel.tr,
              onChanged: (String? value) {
                controller.accidentType.value = value ?? '';
              },
            ),
            Obx(() => AnimatedContainer(
              width: TDeviceUtils.getScreenWidth(context),
              height: controller.accidentType.value == TTexts.accidentTypeOther.tr ? 130 : 0,
              margin: EdgeInsetsDirectional.only(
                top: controller.accidentType.value == TTexts.accidentTypeOther.tr
                    ? TSizes.md
                    : 0,
              ),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              color: Colors.transparent,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(TTexts.other.tr),
                    const SizedBox(height: TSizes.md),
                    TextFormField(
                      controller:
                      controller.otherAccidentTypeController,
                      maxLines: 2,
                      decoration: InputDecoration(labelText: TTexts.other.tr),
                      validator: (value) =>
                          TValidator.validateEmptyText(TTexts.other.tr, value),
                    ),
                    const SizedBox(height: TSizes.md),
                  ],
                ),
              ),
            )),


            const SizedBox(height: TSizes.spaceBtwSections),

            // Number of parties
            NumberField(
              controller: controller.partiesInvolvedController,
              label: TTexts.accidentPartiesLabel.tr,
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            // Description
            Text(
              TTexts.accidentDescriptionTitle.tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: TSizes.md),
            TextFormField(
              controller: controller.descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: TTexts.accidentDescriptionHint.tr,
              ),
              validator: (value) =>
                  TValidator.validateEmptyText(TTexts.accidentDescriptionTitle.tr, value),
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            // Contacted Traffic?
            YesNoQuestion(
              text: TTexts.contactedTrafficQuestion.tr,
              selectedIndex: controller.hasContactedTraffic,
            ),

            const SizedBox(height: TSizes.spaceBtwSections),

            PrimaryButton(
              loading: false.obs,
              title: TTexts.next.tr,
              radius: 100,
              buttonBackgroundColor: TColors.primary,
              onPressed: onContinuePressed,
            ),

            // const SizedBox(height: TSizes.spaceBtwSections),

            // CustomOutLineButton(
            //   title: TTexts.backLabel.tr,
            //   onPressed: onBackPressed,
            // ),

            const SizedBox(height: 200),
          ],
        ),
      ),
    );
  }
}
