import 'package:alama/common/widgets/buttons/primary_button.dart';
import 'package:alama/navigation_menu.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../data/services/exporter.dart';
import '../general_popups/primary_popup_container.dart';

class InsuranceBackOutPopup extends StatelessWidget {
  const InsuranceBackOutPopup({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final loading = false.obs;
    return PrimaryPopupContainer(
      headIcon: TIcons.saveIcon,
      title: TTexts.leaveThisFormTitle.tr,
      subTitle:TTexts.leaveThisFormSubTitle.tr,
      loading: loading,
      buttonText: TTexts.discardAndExit.tr,
      buttonBackgroundColor: TColors.red,
      subTitleTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(top: TSizes.defaultSpace,start: TSizes.md,end: TSizes.md),
        child: PrimaryButton(loading: false.obs, title: TTexts.saveAndExit.tr, onPressed: ()=>Get.offAll(() => const NavigationMenu()),buttonBackgroundColor: TColors.green,),
      ),
    );
  }
}
