import '../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../common/widgets/texts/section_header.dart';
import '../../../../../data/services/exporter.dart';
import '../../model/claim_car_model.dart';
import 'claim_car_card.dart';
// import 'booking_property_details.dart';

class UnderReviewClaimsTab extends StatelessWidget {
  const UnderReviewClaimsTab({super.key});

  @override
  Widget build(BuildContext context) {
    List<ClaimCarModel> underReview = [
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Benz CL250',
        plateNumber: 'DUB-54321',
        status: TTexts.underReviewLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Toyota Yaris',
        plateNumber: 'DUB-54321',
        status: TTexts.underReviewLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Benz CL250',
        plateNumber: 'DUB-54321',
        status: TTexts.underReviewLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
    ];
    return RefreshIndicator(
      color: TColors.accent,
      backgroundColor: THelperFunctions.isDarkMode(context)?TColors.darkContainer:TColors.white,
      onRefresh: () => Future.delayed(
        const Duration(milliseconds: 500),
            () {
          debugPrint("ongoing booking tab");
        },
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(TSizes.defaultSpace),
          child: Column(
            children: [

               TSectionHeading(
                title: TTexts.underReviewLabel.tr,
                showActionButton: false,
              ),

              const SizedBox(
                height: TSizes.md,
              ),
              ListLayout(
                padding: EdgeInsets.zero,
                separatorHeight: TSizes.md,
                itemBuilder: (_, index) => ClaimCarCard(car: underReview[index],),
                itemCount: underReview.length,
              ),
              SizedBox(
                height: TDeviceUtils.getBottomNavigationBarHeight() * 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
