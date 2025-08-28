import '../../../../data/services/exporter.dart';
import '../../../../utils/constants/icons_strings.dart';
import '../../../insurance_plans/screens/new_insurance/screens/new_insurance_screen.dart';

class AddNewCarCard extends StatelessWidget {
  const AddNewCarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
      showBorder: false,
      height: 120,
      width: 120,
      onPressed: () => Get.to(() => NewInsuranceScreen()),
      padding: const EdgeInsets.symmetric(vertical: TSizes.sm),
      backgroundColor: TColors.secondary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(TIcons.addIcon, height: 24),
          const SizedBox(height: TSizes.sm),
          Text(
            TTexts.addNewCarTitle.tr,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: TColors.primary),
          ),
        ],
      ),
    );
  }
}
