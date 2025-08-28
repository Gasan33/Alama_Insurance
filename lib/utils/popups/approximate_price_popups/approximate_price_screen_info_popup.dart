import 'package:alama/utils/constants/icons_strings.dart';
import '../../../data/services/exporter.dart';
import '../general_popups/primary_popup_container.dart';

class ApproximatePriceScreenInfoPopup extends StatelessWidget {
  const ApproximatePriceScreenInfoPopup({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final loading = false.obs;
    return PrimaryPopupContainer(
      headIcon: TIcons.approximateIcon,
      title: TTexts.approxPriceHowWeCalculate.tr,
      subTitle: TTexts.approxPriceCalculationDesc.tr,
      loading: loading,
      buttonText: TTexts.sContinue.tr,
      buttonBackgroundColor: TColors.primary,
      showCancelButton: false,
      subTitleTextStyle: Theme.of(context)
          .textTheme
          .bodyMedium!
          .copyWith(fontWeight: FontWeight.w600),
      onPressed: onPressed,
    );
  }
}
