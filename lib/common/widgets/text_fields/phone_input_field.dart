import 'package:alama/features/insurance_plans/controllers/new_insurance_controllers/kyc_form_controller.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../utils/constants/text_strings.dart';
import '../../../utils/validators/validation.dart';

class PhoneInputField extends StatelessWidget {
  final TextEditingController controller;
  final Rx<CountryCode?> selectedCountryCode;
  final Function(CountryCode)? onCountryPicked;
  final Function(String)? onChanged;
  const PhoneInputField({
    super.key,
    required this.controller,
    required this.selectedCountryCode,
    this.onCountryPicked, this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final country =
          selectedCountryCode.value ??
          CountryCode.fromDialCode('+249'); // Default fallback

      return TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: TTexts.phone.tr,
          hintText: '9XXXXXXXX',
          prefixIcon: GestureDetector(
            onTap: () async {

              final picked = await KycFormController.instance.countryPicker
                  .showPicker(context: context);
              // Null check
              if (picked != null) debugPrint("$picked");
              if (picked != null) {
                selectedCountryCode.value = picked;
                onCountryPicked?.call(picked);
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    country!.flagUri,
                    width: 24,
                    height: 16,
                    fit: BoxFit.cover,
                    package: country.flagImagePackage,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    country.dialCode,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 18.0),
          counterText: '',
        ),
        maxLength: 9,

        keyboardType: TextInputType.phone,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onChanged,
        validator: (value) => TValidator.validatePhoneNumber(value),
      );
    });
  }
}
