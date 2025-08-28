import 'package:alama/common/widgets/layouts/list_layout.dart';
import 'package:alama/common/widgets/login_sing_up_widgets/login_signup_header.dart';
import 'package:alama/common/widgets/texts/section_header.dart';
import 'package:alama/data/services/exporter.dart';
import 'package:alama/features/home/controllers/home_controller.dart';
import 'package:alama/features/home/models/insured_car_model.dart';
import 'package:alama/features/home/screens/widgets/insurance_card.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/new_insurance_screen.dart';
import 'package:alama/features/insurance_plans/screens/renew_insurance/screens/select_car_to_renew_insurance_screen.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../navigation_menu.dart';
import '../../insurance_plans/screens/accident/screens/select_car_to_report_accident_screen.dart';
import '../../insurance_plans/screens/approximate_price/approximate_price_screen.dart';
import 'widgets/add_new_car_card.dart';
import 'widgets/insured_car_card.dart';
import 'widgets/quick_actions.dart';
import 'widgets/recent_claim_card.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Get.locale?.languageCode == 'ar';
    final controller = Get.put(HomeController());
    List<InsuredCarModel> cars = [
      InsuredCarModel(
        id: "1",
        name: "Toyota Yaris",
        image: TImage.car2,
        numberOfClaims: 0,
      ),
      InsuredCarModel(
        id: "2",
        name: "Benz CL250",
        image: TImage.car1,
        numberOfClaims: 3,
      ),
    ];
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: TSizes.defaultSpace),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: TSizes.defaultSpace,
              ),
              child: Obx(
                () => LoginSignUpHeader(
                  title: controller.loading.value
                      ? ""
                      : isArabic
                      ? "مرحبًا بعودتك ${controller.user.fullName.toUpperCase()}"
                      : "Welcome Back ${controller.user.fullName.toUpperCase()}",
                  showLogo: false,
                ),
              ),
            ),
            const SizedBox(height: TSizes.defaultSpace),
            InsuranceCard(isArabic: isArabic),
            const SizedBox(height: TSizes.defaultSpace),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: TSizes.defaultSpace,
              ),
              child: TSectionHeading(
                title: isArabic ? "إجراءات سريعة" : "Quick Actions",
                showActionButton: false,
              ),
            ),
            const SizedBox(height: TSizes.defaultSpace),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: TSizes.defaultSpace,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  QuickActionButton(
                    label: TTexts.accidentTitle.tr,
                    icon: TIcons.accidentIcon,
                    onTap: () =>
                        Get.to(() => SelectCarToReportAccidentScreen()),
                  ),
                  QuickActionButton(
                    label: TTexts.newTitle.tr,
                    icon: TIcons.addIcon,
                    onTap: () => Get.to(() => NewInsuranceScreen()),
                  ),
                  QuickActionButton(
                    label: TTexts.renewalTitle.tr,
                    icon: TIcons.renewIcon,
                    onTap: () =>
                        Get.to(() => SelectCarToRenewInsuranceScreen()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: TSizes.defaultSpace),
            Center(
              child: QuickActionButton(
                label: TTexts.approximatePrice.tr,
                icon: TIcons.approximateIcon,
                onTap: () => Get.to(() => ApproximatePriceScreen()),
              ),
            ),

            const SizedBox(height: TSizes.defaultSpace),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: TSizes.defaultSpace,
              ),
              child: TSectionHeading(
                title: isArabic ? "سياراتك المؤمنة" : "Your Insured Cars",
                onPressed: () {
                  NavigationController.instance.currentPageIndex.value = 1;
                },
              ),
            ),
            SizedBox(
              height: 155,
              child: ListLayout(
                scrollDirection: Axis.horizontal,
                physics: AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsetsDirectional.only(
                  start: TSizes.defaultSpace,
                  end: TSizes.defaultSpace,
                  bottom: TSizes.sm,
                ),
                itemCount: cars.length + 1,
                separatorWidth: TSizes.md,
                itemBuilder: (context, index) {
                  if (index == cars.length) {
                    return const AddNewCarCard();
                  }
                  return InsuredCarCard(car: cars[index]);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: TSizes.defaultSpace,
              ),
              child: TSectionHeading(
                title: isArabic ? "المطالبات الأخيرة" : "Recent Claims",
                onPressed: () {
                  NavigationController.instance.currentPageIndex.value = 2;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: TSizes.defaultSpace,
              ),
              child: TRoundedContainer(
                padding: EdgeInsetsDirectional.all(TSizes.sm),
                child: ListLayout(
                  itemCount: 3,
                  separatorHeight: TSizes.sm,
                  showDivider: true,
                  itemBuilder: (context, index) =>
                      RecentClaimCard(isArabic: isArabic),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
