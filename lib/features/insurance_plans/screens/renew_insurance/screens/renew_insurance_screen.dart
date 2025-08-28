

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/texts/horizontal_title_sub_title_widget.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../navigation_menu.dart';
import '../../../../../utils/local_storage/storage_utility.dart';
import '../../../../../utils/popups/insurance_plans_popups/insurance_back_out_popup.dart';
import '../../../controllers/renew_insurance_controllers/renew_insurance_form_controller.dart';
import 'widgets/renew_insurance_form.dart';

class RenewInsuranceScreen extends StatelessWidget {
  const RenewInsuranceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RenewInsuranceFormController());
    return Scaffold(
      appBar: TAppBar(

        onBackPressed: (){
          showDialog(
            context: context,
            builder: (context) => InsuranceBackOutPopup(
              onPressed: (){
                controller.currentPageIndex.value = 0;
                controller.underReview.value = false;
                TLocalStorage().saveData("RENEW_PAGE_INDEX", 0);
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
            children: [
              HorizontalTitleSubTitleWidget(
                title: TTexts.renewTitle.tr,
                subTitle: TTexts.renewSubTitle2.tr,
                crossAxisAlignment: CrossAxisAlignment.start,
                subTitleAlign: TextAlign.start,
              ),
              const SizedBox(height: TSizes.defaultSpace),
              RenewInsuranceForm(),
            ],
          ),
        ),
      ),
    );
  }
}
