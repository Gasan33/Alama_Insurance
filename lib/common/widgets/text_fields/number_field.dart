import 'package:flutter/services.dart';

import '../../../data/services/exporter.dart';
import '../../../utils/validators/validation.dart';

class NumberField extends StatelessWidget {
  const NumberField({super.key, required this.controller, required this.label, this.onChanged,});
  final TextEditingController controller;final String label;
  final Function(String)? onChanged;
  // final VoidCallback? onDone;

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
          onChanged: controller.text ==" "?null: onChanged,
          keyboardType: const TextInputType.numberWithOptions(decimal: true,),
          textInputAction: TextInputAction.done,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
          ],
          validator: (value) => TValidator.validatePositiveNumber(label, value),
          onFieldSubmitted: (_) {
            // if (onDone != null) onDone!();
            FocusScope.of(context).unfocus();
          },
        ),
      ],
    );
  }
}
