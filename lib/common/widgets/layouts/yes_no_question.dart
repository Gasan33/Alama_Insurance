import '../../../data/services/exporter.dart';
import '../../../utils/local_storage/storage_utility.dart';
import '../texts/custom_radio_button_group.dart';

class YesNoQuestion extends StatelessWidget {
  const YesNoQuestion({super.key, required this.text, required this.selectedIndex, this.saveKey, this.textStyle, this.onPressed});

  final String text;
  final RxInt selectedIndex;
  final String? saveKey;
  final TextStyle? textStyle;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: textStyle ?? Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        Obx(
              ()=> CustomRadioButtonGroup(
            options: [TTexts.yes.tr, TTexts.no.tr],
            selectedIndex: selectedIndex.value, // means nothing selected yet
            onChanged: (index) {
              debugPrint("Selected index: $index");
              selectedIndex.value = index;
              if(saveKey!=null) TLocalStorage().saveData(saveKey!, true);
              onPressed;
            },
                onPressed: onPressed,
            validator: (value) {
              if (value == null || value == -1) {
                return Get.locale == arabic?"الرجاء تحديد خيار": "Please select an option";
              }
              return null;
            },
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
      ],
    );
  }
}
