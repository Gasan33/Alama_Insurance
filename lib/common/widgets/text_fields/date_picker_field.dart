
import '../../../data/services/exporter.dart';
import '../../../utils/popups/general_popups/calender_popup.dart';
import '../../../utils/validators/validation.dart';

class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.controller,
    required this.label, this.initialDate, this.lastDate, this.enablePastDates, this.onChanged, this.saveKey, this.onPressed, this.validate=true,
  });

  final TextEditingController controller;
  final String label;
  final Function(String)? onChanged;
  final VoidCallback? onPressed;
  final DateTime? initialDate,lastDate;
  final bool? enablePastDates;
  final bool validate;
  final String? saveKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller,
          readOnly: true,
          keyboardType: TextInputType.datetime,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: label,
            hintText: TTexts.chooseDate.tr,
          ),
          onTap: () async {
            final onSelectDate =false.obs;
            showDialog(
              context: context,
              builder: (context) => Obx(
                ()=> CalenderPopUpForm(
                  title: TTexts.selectDateTitle.tr,
                  subTitle: "",//TTexts.selectDateSubTitle.tr,
                  buttonText: TTexts.sContinue.tr,
                  minDate: initialDate,
                  maxDate: lastDate,
                  enablePastDates: enablePastDates??false,
                  onSelectedDate: (arg) {
                    dynamic date = THelperFunctions.dateSelection(arg);
                    debugPrint("********************** Date $date");
                    onSelectDate.value=true;
                    controller.text=date.toString().split(" ")[0];
                  },
                  onPressed: onSelectDate.value?onPressed:null,
                ),
              ),
            );
          },
          onChanged: onChanged,
          validator:validate? (value) => TValidator.validateEmptyText(label, value):null,
        ),
      ],
    );
  }
}
