import '../../../data/services/exporter.dart';
import '../custom_shapes/dropDown/custom_drop_down_field.dart';

class DropDownFieldWithTitle extends StatelessWidget {
  const DropDownFieldWithTitle({super.key, required this.label, required this.items, required this.onChanged,  this.validate=false, this.initialItem});
  final String label;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool validate;
  final String? initialItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: TSizes.md),
        CustomDropDownField(
          items: items,
          hintText: label,
          onChanged: onChanged,
          validate: validate,
          initialItem: initialItem,

        ),
      ],
    );
  }
}
