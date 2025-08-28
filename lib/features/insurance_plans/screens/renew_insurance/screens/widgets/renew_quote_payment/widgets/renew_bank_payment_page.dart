import 'package:alama/common/widgets/feed_back_screens/not_available_screen.dart';
import '../../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../../data/services/exporter.dart';

class RenewBankPaymentPage extends StatelessWidget {
  const RenewBankPaymentPage({super.key, this.onPressed});
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionHeadingWithEditIcon(
          title: TTexts.bankPayment.tr,
          showEditButton: false,
        ),
        const SizedBox(height: TSizes.defaultSpace),
        NotAvailableScreen(
          title: TTexts.notAvailable.tr,
          subTitle: TTexts.notAvailableDes.tr,
          image: TImage.notAllowed,
          showButton: false,
        ),
      ],
    );
  }
}
