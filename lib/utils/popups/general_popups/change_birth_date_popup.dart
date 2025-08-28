import '../../../../data/services/exporter.dart';
import 'calender_popup.dart';

class ChangeBirthDatePopUpForm extends StatelessWidget {
  const ChangeBirthDatePopUpForm({super.key, this.onPressed, required this.controller});
  final VoidCallback? onPressed;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final onDataSelect =false.obs;
    return Obx(
      ()=> CalenderPopUpForm(
        title: TTexts.dobTitle.tr,
        subTitle: "",
        buttonText: TTexts.saveAndContinue.tr,
        onPressed: onDataSelect.value? onPressed:null,
        maxDate: DateTime.now().copyWith(year: 2005),
        minDate: DateTime.now().copyWith(year: 1940),
        enablePastDates: true,
        initialSelectedDate: DateTime.now().copyWith(year: 1940),
        onSelectedDate: (arg) {
          dynamic date = THelperFunctions.dateSelection(arg);
          debugPrint("********************** Date $date");
          onDataSelect.value=true;
          controller.text=date.toString().split(" ")[0];
        },
      ),
    );
  }
}
