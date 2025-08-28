import '../../../data/services/exporter.dart';
import '../../../utils/validators/validation.dart';

class MaskedTextField extends StatelessWidget {
  const MaskedTextField({super.key, required this.controller, required this.label,  this.onChanged,  this.validate=true});
 final TextEditingController controller;final String label;
  final Function(String)? onChanged;
  final bool validate;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(labelText: label),
          onChanged: onChanged,
          validator:validate? (value) => TValidator.validateEmptyText(label, value):null,
        ),
      ],
    );
  }
}
