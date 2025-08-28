import '../../../../data/services/exporter.dart';
import '../../models/insured_car_model.dart';

class InsuredCarCard extends StatelessWidget {
  final InsuredCarModel car;

  const InsuredCarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
      showBorder: false,
      height: 120,
      width: 120,
      padding: const EdgeInsets.symmetric(vertical: TSizes.sm),
      shadow: TShadowStyle.containerShadow2,
      backgroundColor: TColors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            car.image,
            height: 60,
            width: double.infinity,
            fit: BoxFit.contain,
          ),
          Text(
            car.name,
            style: Theme.of(context).textTheme.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
          TRoundedContainer(
            showBorder: false,
            backgroundColor: TColors.secondary,
            padding: const EdgeInsets.symmetric(
              horizontal: TSizes.sm,
              vertical: TSizes.xs,
            ),
            radius: TSizes.sm,
            child: Text(
              "${car.numberOfClaims} ${car.numberOfClaims == 1 ? TTexts.claimTitle.tr : TTexts.claimTitle.tr}",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w600,
                color: TColors.primary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
