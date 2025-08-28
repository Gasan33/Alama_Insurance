

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/texts/horizontal_title_sub_title_widget.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../navigation_menu.dart';
import '../../../../../utils/local_storage/storage_utility.dart';
import '../../../../../utils/popups/insurance_plans_popups/insurance_back_out_popup.dart';
import '../../../controllers/accident_controllers/accident_report_form_controller.dart';
import 'widgets/accident_report_form.dart';

class AccidentReportScreen extends StatelessWidget {
  const AccidentReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AccidentReportFormController());

    return Scaffold(
      appBar: TAppBar(

        onBackPressed: (){
          showDialog(
            context: context,
            builder: (context) => InsuranceBackOutPopup(
              onPressed: (){
                controller.currentPageIndex.value = 0;
                controller.underReview.value = false;
                TLocalStorage().saveData("ACCIDENT_PAGE_INDEX", 0);
                Get.offAll(() => const NavigationMenu());
              },
            ),
          );
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HorizontalTitleSubTitleWidget(
                title: TTexts.reportAccidentTitle.tr,
                subTitle: TTexts.reportAccidentSubTitle2.tr,
                crossAxisAlignment: CrossAxisAlignment.start,
                subTitleAlign: TextAlign.start,
              ),
              const SizedBox(height: TSizes.defaultSpace),
             const AccidentReportForm(),
            ],
          ),
        ),
      ),
    );
  }
}
