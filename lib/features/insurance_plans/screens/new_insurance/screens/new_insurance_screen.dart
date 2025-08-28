import 'package:alama/common/widgets/appbar/appbar.dart';
import 'package:alama/common/widgets/texts/horizontal_title_sub_title_widget.dart';
import 'package:alama/utils/popups/insurance_plans_popups/insurance_back_out_popup.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../navigation_menu.dart';
import '../../../../../utils/local_storage/storage_utility.dart';
import '../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';
import 'widgets/new_insurance_form.dart';

class NewInsuranceScreen extends StatelessWidget {
  const NewInsuranceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NewInsuranceFormController());

    return Scaffold(
      appBar: TAppBar(
        onBackPressed: (){
          showDialog(
            context: context,
            builder: (context) => InsuranceBackOutPopup(
              onPressed: (){
                controller.currentPageIndex.value = 0;
                controller.underReview.value = false;
                TLocalStorage().saveData("PAGE_INDEX", 0);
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
                title: TTexts.newInsuranceTitle.tr,
                subTitle: TTexts.newInsuranceSubTitle.tr,
                crossAxisAlignment: CrossAxisAlignment.start,
                subTitleAlign: TextAlign.start,
              ),
              NewInsuranceForm(),
            ],
          ),
        ),
      ),
    );
  }
}
