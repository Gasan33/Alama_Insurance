import '../../../../../../../../common/widgets/buttons/custom_out_line_button.dart';
import '../../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../../common/widgets/icons/dotted_circle_border_icon.dart';
import '../../../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../../../common/widgets/texts/horizontal_icon_text.dart';
import '../../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../../../../utils/popups/general_popups/calender_popup.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_preview_and_evaluation_form_controller.dart';
import '../../../../../../models/new_insurance_models/location_option_model.dart';

class RenewVisitExaminationCenterPage extends StatelessWidget {
  const RenewVisitExaminationCenterPage({super.key, this.onContinuePressed, this.onBackPressed});
  final VoidCallback? onContinuePressed, onBackPressed;
  @override
  Widget build(BuildContext context) {
    final controller = RenewPreviewAndEvaluationFormController.instance;

    final locationList = [
      LocationOptionModel(
        title: TTexts.centerTitle1.tr,
        address: TTexts.centerAddress1.tr,
        timing: TTexts.centerTime.tr,
        icon: TIcons.buildingIcon,
      ),
      LocationOptionModel(
        title: TTexts.centerTitle2.tr,
        address: TTexts.centerAddress2.tr,
        timing: TTexts.centerTime.tr,
        icon: TIcons.buildingIcon,
      ),
      LocationOptionModel(
        title: TTexts.centerTitle3.tr,
        address: TTexts.centerAddress3.tr,
        timing: TTexts.centerTime.tr,
        icon: TIcons.buildingIcon,
      ),
      // Add more items if needed
    ];
    return  Column(
      children: [
        SectionHeadingWithEditIcon(
          title: TTexts.examinationCentersTitle.tr,
          showEditButton: false,
        ),
        const SizedBox(height: TSizes.defaultSpace),
        ListLayout(
          itemCount: locationList.length,
          padding: EdgeInsets.zero,
          separatorHeight: TSizes.md,
          itemBuilder: (_, index) => Obx(
                () => LocationOptionCard(
              index: index,
              selectedIndex: controller.selectOption.value,
              onTap: () {
                controller.selectOption.value = index;
                showDialog(
                  context: context,
                  builder: (context) => CalenderPopUpForm(
                    title: TTexts.selectDateTitle.tr,
                    subTitle:
                    TTexts.selectDateSubTitle.tr,
                    buttonText: TTexts.saveAndContinue.tr,
                    onPressed: () {Get.back();},
                  ),
                );
              },
              data: locationList[index],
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

class LocationOptionCard extends StatelessWidget {
  const LocationOptionCard({
    super.key,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
    required this.data,
  });

  final int index;
  final int selectedIndex;
  final VoidCallback onTap;
  final LocationOptionModel data;

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: onTap,
      child: TRoundedContainer(
        height: 110,
        width: double.infinity,
        padding: EdgeInsetsDirectional.all(TSizes.md),
        borderColor: isSelected ? TColors.primary : TColors.softGrey,
        child: Row(
          children: [
            DottedCircleBorderIcon(
              icon: data.icon,
              backgroundColor: isSelected
                  ? TColors.secondary
                  : TColors.softGrey,
              borderColor: isSelected ? TColors.primary : TColors.grey,
              iconColor: isSelected ? TColors.primary : TColors.grey,
            ),
            const SizedBox(width: TSizes.defaultSpace),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: isSelected ? TColors.fontColor : TColors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: TSizes.md),
                HorizontalIconText(
                  icon: TIcons.locationIcon,
                  title: data.address,
                  isSub: false,
                  titleTextStyle: Theme.of(context).textTheme.labelSmall!
                      .copyWith(
                    color: isSelected ? TColors.fontColor : TColors.grey,
                  ),
                  maxLine: 2,
                ),
                const SizedBox(height: TSizes.sm),
                HorizontalIconText(
                  icon: TIcons.timeAlarmIcon,
                  title: data.timing,
                  isSub: false,
                  titleTextStyle: Theme.of(context).textTheme.labelSmall!
                      .copyWith(
                    color: isSelected ? TColors.fontColor : TColors.grey,
                  ),
                  maxLine: 2,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
