import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../common/widgets/texts/horizontal_title_sub_title_widget.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../utils/constants/icons_strings.dart';
import '../../../../my_policies/model/policy_actions.dart';
import '../../../../my_policies/model/policy_car_model.dart';
import '../../../../my_policies/screen/widgets/policy_car_card.dart';
import 'accident_report_screen.dart';

class SelectCarToReportAccidentScreen extends StatelessWidget {
  const SelectCarToReportAccidentScreen({super.key});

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
          PolicyAction(
            title: TTexts.downloadPDFTitle.tr,
            iconPath: TIcons.downloadPDFIcon,
          ),
        ],
      ),
      PolicyCarModel(
        carName: 'Toyota Yaris',
        carImage: TImage.car2,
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
          PolicyAction(
            title: TTexts.downloadPDFTitle.tr,
            iconPath: TIcons.downloadPDFIcon,
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: TAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HorizontalTitleSubTitleWidget(
                title: TTexts.reportAccidentTitle.tr,
                subTitle: TTexts.reportAccidentSubTitle1.tr,
                crossAxisAlignment: CrossAxisAlignment.start,
                subTitleAlign: TextAlign.start,
              ),
              const SizedBox(height: TSizes.defaultSpace),
              ListLayout(
                itemCount: policies.length,
                separatorHeight: TSizes.md,
                itemBuilder: (_, index) => GestureDetector(
                  onTap: () => Get.to(() => AccidentReportScreen()),
                  child: PolicyCarCard(carModel: policies[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
