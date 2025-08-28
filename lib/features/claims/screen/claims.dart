import 'package:alama/features/claims/screen/widgets/accepted_claims_tab.dart';
import 'package:alama/features/claims/screen/widgets/all_claims_tab.dart';
import 'package:alama/features/claims/screen/widgets/rejected_claims_tab.dart';
import 'package:alama/features/claims/screen/widgets/under_review_claims_tab.dart';

import '../../../common/widgets/custom_shapes/containers/status_container.dart';
import '../../../data/services/exporter.dart';
import '../controllers/claims_controller.dart';

class Claims extends StatelessWidget {
  const Claims({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ClaimsController());

    List<String> labels = [
      TTexts.allLabel.tr,
      TTexts.acceptedLabel.tr,
      TTexts.underReviewLabel.tr,
      TTexts.rejectedLabel.tr,
    ];

    List<Widget> tabs = List.generate(4, (index) {
      return Obx(() {
        final isSelected = controller.currentPageIndex.value == index;
        return StatusContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: TSizes.sm,
            vertical: TSizes.sm,
          ),
          textStyle: isSelected
              ? Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(color: Colors.white)
              : Theme.of(context).textTheme.bodySmall,
          backgroundColor: isSelected ? TColors.primary : Colors.white,
          label: labels[index],
        );
      });
    });

    List<Widget> tabsBody = const [
      AllClaimsTab(),
      AcceptedClaimsTab(),
      UnderReviewClaimsTab(),
      RejectedClaimsTab(),
    ];

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const NetworkCheckerContainer(),
          automaticallyImplyLeading: false,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0),
            child: TabBar(
              labelPadding: const EdgeInsets.symmetric(horizontal: TSizes.xs),
              indicatorSize: TabBarIndicatorSize.label,
              indicator: const BoxDecoration(color: Colors.transparent),
              onTap: controller.tabBarButtonClicked,
              tabs: tabs,
            ),
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: tabsBody,
        ),
      ),
    );
  }
}
