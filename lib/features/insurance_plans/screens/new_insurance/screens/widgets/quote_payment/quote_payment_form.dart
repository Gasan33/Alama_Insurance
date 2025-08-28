import 'package:alama/common/widgets/feed_back_screens/under_review_screen.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/quote_payment/widgets/bank_payment_page.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/quote_payment/widgets/bill_payment_page.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/quote_payment/widgets/personal_data_section.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/quote_payment/widgets/quote_and_payment_section.dart';
import 'package:alama/features/insurance_plans/screens/new_insurance/screens/widgets/quote_payment/widgets/vehicle_data_section.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../../../common/widgets/icons/category_icon.dart';
import '../../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../../common/widgets/texts/section_heading_with_edit_icon.dart';
import '../../../../../../../data/services/exporter.dart';
import '../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';
import '../../../../../controllers/new_insurance_controllers/quote_and_payment_form_controller.dart';

class QuotePaymentForm extends StatelessWidget {
  const QuotePaymentForm({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(QuoteAndPaymentFormController());
    final List<Map<String, dynamic>> categories = [
      {
        'title': TTexts.bankPayment.tr,
        'icon': TIcons.bankIcon,
        'page': BankPaymentPage(),
      },
      {
        'title': TTexts.billPayment.tr,
        'icon': TIcons.billIcon,
        'page': BillPaymentPage(onPressed: onPressed),
      },
    ];

    return Obx(
      () => NewInsuranceFormController.instance.underReview.value
          ? UnderReviewScreen(
              image: TImage.underReview,
              title: TTexts.underReviewTitle.tr,
              subTitle: TTexts.underReviewSubTitle.tr,
              onPressed: () =>
                  NewInsuranceFormController.instance.underReview.value =
                      false,
            )
          : SingleChildScrollView(
            child: Column(
                children: [
                  const SizedBox(height: TSizes.defaultSpace),
                  SectionHeadingWithEditIcon(
                    title: TTexts.personalData.tr,
                    showEditButton: true,
                    onPressed: () =>
                        NewInsuranceFormController.instance.goToPage(0),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  PersonalDataSection(user: controller.user,),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  SectionHeadingWithEditIcon(
                    title: TTexts.vehicleDetailsTitle.tr,
                    showEditButton: true,
                    onPressed: () =>
                        NewInsuranceFormController.instance.goToPage(1),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  VehicleDataSection(vehicleModel: controller.vehicleModel,),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  SectionHeadingWithEditIcon(
                    title: TTexts.quoteAndPaymentTitle.tr,
                    showEditButton: false,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  const QuoteAndPaymentSection(),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  TRoundedContainer(
                    showBorder: false,
                    backgroundColor: TColors.softGrey,
                    padding: const EdgeInsetsDirectional.all(TSizes.md),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Iconsax.document_download, color: TColors.primary),
                        const SizedBox(width: TSizes.sm),
                        Text(
                          TTexts.downloadQuote.tr,
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(color: TColors.primary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                
                  PrimaryButton(
                    onPressed: () => controller.showPaymentMethod.value = true,
                    title: TTexts.proceedToPay.tr,
                    radius: 100,
                    buttonBackgroundColor: TColors.primary,
                    loading: false.obs,
                  ),
                  const SizedBox(height: TSizes.defaultSpace),
                  Obx(
                    () => controller.showPaymentMethod.value
                        ? Column(
                            children: [
                              SectionHeadingWithEditIcon(
                                title: TTexts.paymentMethod.tr,
                                showEditButton: false,
                              ),
                              const SizedBox(height: TSizes.defaultSpace),
                              SizedBox(
                                height: 110,
                                child: Center(
                                  child: ListLayout(
                                    physics:
                                        const AlwaysScrollableScrollPhysics(),
                                    scrollDirection: Axis.horizontal,
                                    separatorWidth: TSizes.defaultSpace,
                                    itemCount: categories.length,
                                    itemBuilder: (_, index) => Obx(
                                      () => CategoryIconButton(
                                        index: index,
                                        isMultiple: false,
                                        selectedIndex: controller
                                            .selectCategoryOption
                                            .value,
                                        icon: categories[index]['icon'],
                                        category: categories[index]['title'],
                                        dottedCircleBorderHeight: 72,
                                        iconSize: 32,
                                        onPressed: () {
                                          controller
                                                  .selectCategoryOption
                                                  .value =
                                              index;
                                          controller.updatePageIndicator(index);
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                
                              SizedBox(
                                height: 700,
                                width: double.infinity,
                                child: PageView(
                                  controller: controller.pageController,
                                  physics: const NeverScrollableScrollPhysics(),
                                  onPageChanged: controller.updatePageIndicator,
                                  children: categories
                                      .map((e) => e['page'] as Widget)
                                      .toList(),
                                ),
                              ),
                            ],
                          )
                        : const SizedBox(),
                  ),
                  const SizedBox(height: TSizes.defaultSpace * 2),
                ],
              ),
          ),
    );
  }
}
