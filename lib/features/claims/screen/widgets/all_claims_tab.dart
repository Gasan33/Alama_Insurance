import 'package:alama/features/claims/screen/widgets/claim_car_card.dart';

import '../../../../../common/widgets/texts/section_header.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../common/widgets/layouts/list_layout.dart';
import '../../model/claim_car_model.dart';

class AllClaimsTab extends StatelessWidget {
  const AllClaimsTab({super.key});

  @override
  Widget build(BuildContext context) {
    List<ClaimCarModel> accepted = [
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Benz CL250',
        plateNumber: 'DUB-54321',
        status: TTexts.claimAcceptedLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
    ClaimCarModel(
    claimId: 'LA0029030117',
    carModel: 'Toyota Yaris',
    plateNumber: 'DUB-54321',
    status: TTexts.claimAcceptedLabel.tr,
    location: TTexts.lagosTitle.tr,
    dateTime: DateTime(2022, 1, 2, 16, 44),
    ),
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Toyota Yaris',
        plateNumber: 'DUB-54321',
        status: TTexts.claimAcceptedLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
      // TImage.prop4,
    ];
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
    List<ClaimCarModel> rejected = [
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Benz CL250',
        plateNumber: 'DUB-54321',
        status: TTexts.rejectedLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Toyota Yaris',
        plateNumber: 'DUB-54321',
        status: TTexts.rejectedLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
      ClaimCarModel(
        claimId: 'LA0029030117',
        carModel: 'Benz CL250',
        plateNumber: 'DUB-54321',
        status: TTexts.rejectedLabel.tr,
        location: TTexts.lagosTitle.tr,
        dateTime: DateTime(2022, 1, 2, 16, 44),
      ),
    ];
    return RefreshIndicator(
      color: TColors.accent,
      backgroundColor: THelperFunctions.isDarkMode(context)
          ? TColors.darkContainer
          : TColors.white,
      onRefresh: () => Future.delayed(const Duration(milliseconds: 500), () {
        debugPrint("All Claims tab");
      }),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(TSizes.defaultSpace),
          child: Column(
            children: [
              TSectionHeading(
                title: TTexts.acceptedLabel.tr,
                showActionButton: false,
              ),
              const SizedBox(height: TSizes.md),
              ListLayout(
                padding: EdgeInsets.zero,
                separatorHeight: TSizes.md,
                itemBuilder: (_, index) => ClaimCarCard(car: accepted[index],),
                itemCount: accepted.length,
              ),
              const SizedBox(height: TSizes.md),
              TSectionHeading(
                title: TTexts.underReviewLabel.tr,
                showActionButton: false,
              ),
              const SizedBox(height: TSizes.md),
              ListLayout(
                padding: EdgeInsets.zero,
                separatorHeight: TSizes.md,
                itemBuilder: (_, index) => ClaimCarCard(car: underReview[index],),
                itemCount: underReview.length,
              ),
              const SizedBox(height: TSizes.md),
              TSectionHeading(
                title: TTexts.rejectedLabel.tr,
                showActionButton: false,
              ),
              const SizedBox(height: TSizes.md),

              ListLayout(
                padding: EdgeInsets.zero,
                separatorHeight: TSizes.md,
                itemBuilder: (_, index) => ClaimCarCard(car: rejected[index],),
                itemCount: rejected.length,
              ),
              SizedBox(height: TDeviceUtils.getBottomNavigationBarHeight() * 2),
            ],
          ),
        ),
      ),
    );
  }
}
