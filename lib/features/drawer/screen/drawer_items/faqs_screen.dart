import 'package:flutter_easy_faq/flutter_easy_faq.dart';
import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../data/services/exporter.dart';

class FAQsScreen extends StatelessWidget {
  const FAQsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    RxList<String> question = [
      TTexts.faqsQuestion1.tr,
      TTexts.faqsQuestion2.tr,
      TTexts.faqsQuestion3.tr,
      TTexts.faqsQuestion4.tr,
      TTexts.faqsQuestion5.tr,
      TTexts.faqsQuestion6.tr,
      TTexts.faqsQuestion7.tr,
      TTexts.faqsQuestion8.tr,
      TTexts.faqsQuestion9.tr,
      TTexts.faqsQuestion10.tr,
      TTexts.faqsQuestion11.tr,
      TTexts.faqsQuestion12.tr,
    ].obs;
    RxList<String> answer = [
      TTexts.faqsAnswer1.tr,
      TTexts.faqsAnswer2.tr,
      TTexts.faqsAnswer3.tr,
      TTexts.faqsAnswer4.tr,
      TTexts.faqsAnswer5.tr,
      TTexts.faqsAnswer6.tr,
      TTexts.faqsAnswer7.tr,
      TTexts.faqsAnswer8.tr,
      TTexts.faqsAnswer9.tr,
      TTexts.faqsAnswer10.tr,
      TTexts.faqsAnswer11.tr,
      TTexts.faqsAnswer12.tr,
    ].obs;
    return Scaffold(
      appBar: TAppBar(title: Text(TTexts.faqsTitle.tr)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListLayout(
                itemCount: question.length,
                padding: const EdgeInsetsDirectional.all(TSizes.defaultSpace),
                separatorHeight: TSizes.sm,
                itemBuilder: (_, index) => Obx(
                  () => EasyFaq(
                    backgroundColor: THelperFunctions.isDarkMode(context)
                        ? TColors.dark
                        : TColors.white,
                    questionTextStyle: Theme.of(context).textTheme.titleSmall!.copyWith(color: TColors.primary),
                    anserTextStyle: Theme.of(context).textTheme.bodyMedium,

                    question: question[index],
                    answer: answer[index],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// () => FAQ(
//   question: question[index],
//   answer: answer[index],
//   queStyle: Theme.of(context).textTheme.bodyLarge,
//   ansStyle: Theme.of(context).textTheme.bodyMedium,
//   showDivider: false,
//   ansDecoration: BoxDecoration(
//       color: THelperFunctions.isDarkMode(context)
//           ? TColors.dark
//           : TColors.white,
//       border: Border.all(
//           color: THelperFunctions.isDarkMode(context)
//               ? TColors.darkPrimaryBorderColor
//               : TColors.lightPrimaryBorderColor),
//       borderRadius:
//           const BorderRadius.all(Radius.circular(TSizes.sm))),
//   queDecoration: BoxDecoration(
//       color: THelperFunctions.isDarkMode(context)
//           ? TColors.dark
//           : TColors.white,
//       border: Border.all(
//           color: THelperFunctions.isDarkMode(context)
//               ? TColors.darkPrimaryBorderColor
//               : TColors.lightPrimaryBorderColor),
//       borderRadius:
//           const BorderRadius.all(Radius.circular(TSizes.sm))),
// ),
