import 'package:alama/common/widgets/appbar/appbar.dart';
import 'package:alama/utils/constants/icons_strings.dart';

import '../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../utils/popups/support_and_feed_back_popups/feed_back_popup.dart';
import '../../../../../utils/popups/support_and_feed_back_popups/support_popup.dart';
import '../../profile_feature_item.dart';
import '../faqs_screen.dart';

class SupportAndFeedbackScreen extends StatelessWidget {
  const SupportAndFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> title = [
      TTexts.contactSupportTitle.tr,
      TTexts.submitFeedbackTitle.tr,
      TTexts.faqsTitle.tr,
      //   "Developer Contact",
    ];
    List<String> subTitle = [
      TTexts.contactSupportSubTitle.tr,
      TTexts.submitFeedbackSubTitle.tr,
      TTexts.faqsSubTitle.tr,
    ];
    List<String> icons = [
      TIcons.supportIcon,
      TIcons.feedBackIcon,
      TIcons.faqsIcon,
    ];

    List<Widget> onPressed = [
      const SupportPopup(),
      const FeedbackPopup(),
      const FAQsScreen(),
    ];
    return Scaffold(
      appBar: TAppBar(
        title: Text(
          "${TTexts.supportLabel.tr} ${TTexts.and.tr} ${TTexts.feedBackLabel.tr}",
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: TSizes.sm),
              Text(
                TTexts.supportSubTitle.tr,
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: Get.isDarkMode
                      ? TColors.darkFontColor
                      : TColors.darkerGrey,
                ),
              ),
              const SizedBox(height: TSizes.defaultSpace),

              ListLayout(
                itemBuilder: (_, index) => GestureDetector(
                  onTap: () =>index==2?Get.to(onPressed[index]): showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return onPressed[index];
                    },
                  ),
                  child: ProfileFeaturesItemList(
                    icon: icons[index],
                    title: title[index],
                    isVerified: false,
                    showEditButton: false,
                    subTitle: subTitle[index],
                  ),
                ),
                itemCount: title.length,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
