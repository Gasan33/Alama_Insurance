import 'package:alama/common/widgets/layouts/list_layout.dart';
import 'package:alama/features/my_policies/screen/widgets/search_container.dart';
import '../../../data/services/exporter.dart';
import '../../../utils/constants/icons_strings.dart';
import '../model/policy_actions.dart';
import '../model/policy_car_model.dart';
import 'widgets/policy_car_card.dart';

class MyPolicies extends StatelessWidget {
  const MyPolicies({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PolicyCarModel> policies = [
      PolicyCarModel(
        carName: 'Benz CL250',
        carImage: TImage.car1,
        plateNumber: 'DUB-54321',
        certificateNumber: '123456789',
        status: TTexts.activeTitle,
        validUntil: DateTime(2025, 11, 16),
        expiryText: TTexts.expireTitle.tr,
        actions: [
          PolicyAction(
            title: TTexts.viewDocumentTitle.tr,
            iconPath: TIcons.viewDocumentIcon,
          ),
          PolicyAction(
            title: TTexts.researchCertificateTitle.tr,
            iconPath: TIcons.researchCertificateIcon,
          ),
          PolicyAction(
            title: TTexts.trafficReportTitle.tr,
            iconPath: TIcons.trafficReportIcon,
          ),
          PolicyAction(title: TTexts.downloadPDFTitle.tr, iconPath: TIcons.downloadPDFIcon),
        ],
      ),
      PolicyCarModel(
        carName: 'Toyota Yaris',
        carImage: TImage.car2,
        plateNumber: 'DUB-54321',
        certificateNumber: '123456789',
        status: TTexts.endedTitle,
        validUntil: DateTime(2025, 11, 16),
        expiryText: TTexts.expireTitle2.tr,
        actions: [
          PolicyAction(
            title: TTexts.viewDocumentTitle.tr,
            iconPath: TIcons.viewDocumentIcon,
          ),
          PolicyAction(
            title: TTexts.researchCertificateTitle.tr,
            iconPath: TIcons.researchCertificateIcon,
          ),
          PolicyAction(
            title: TTexts.trafficReportTitle.tr,
            iconPath: TIcons.trafficReportIcon,
          ),
          PolicyAction(title: TTexts.downloadPDFTitle.tr, iconPath: TIcons.downloadPDFIcon),
        ],
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: TSizes.defaultSpace),
              const SearchContainer(),
              const SizedBox(height: TSizes.defaultSpace),
              ListLayout(
                itemCount: policies.length,
                separatorHeight: TSizes.md,
                itemBuilder: (_, index) =>
                    PolicyCarCard(carModel: policies[index]),

              ),
            ],
          ),
        ),
      ),
    );
  }
}
