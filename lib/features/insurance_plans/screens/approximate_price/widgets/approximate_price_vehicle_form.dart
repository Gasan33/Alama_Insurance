import 'package:alama/common/widgets/buttons/primary_button.dart';
import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import 'package:alama/common/widgets/text_fields/number_field.dart';
import 'package:alama/common/widgets/texts/section_heading_with_edit_icon.dart';
import 'package:flutter/services.dart';
import '../../../../../common/widgets/text_fields/date_picker_field.dart';
import '../../../../../common/widgets/text_fields/drop_down_field_with_title.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../utils/validators/validation.dart';
import '../../../controllers/approximate_price_controller/approximate_price_controller.dart';

class ApproximatePriceVehicleForm extends StatelessWidget {
  const ApproximatePriceVehicleForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ApproximatePriceController.instance;

    final List<String> vehicleBrands = [
      TTexts.toyota.tr,
      TTexts.nissan.tr,
      TTexts.ford.tr,
      TTexts.hyundai.tr,
      TTexts.bmw.tr,
    ];

    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          SectionHeadingWithEditIcon(
            title: TTexts.vehicleInformation.tr,
            showEditButton: false,
          ),
          SizedBox(height: TSizes.spaceBtwSections),

          _buildCurrencyField(
            controller: controller.insuranceAmountController,
            label: TTexts.insuranceAmount.tr,
          ),

          SizedBox(height: TSizes.spaceBtwSections),

          // Brand + Model
          Row(
            children: [
              Expanded(
                child: DropDownFieldWithTitle(
                  label: TTexts.brand.tr,
                  items: vehicleBrands,
                  onChanged: (value) {
                    controller.selectedBrand.value = value!;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MaskedTextField(
                  controller: controller.modelController,
                  label: TTexts.model.tr,
                ),
              ),
            ],
          ),
          const SizedBox(height: TSizes.defaultSpace),

          // Year + KM
          Row(
            children: [
              Expanded(
                child: DatePickerField(
                  enablePastDates: true,
                  lastDate: DateTime.now(),
                  controller: controller.manufactureYearController,
                  label: TTexts.manufactureYear.tr,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: NumberField(
                  controller: controller.kmController,
                  label: TTexts.kilometersDriven.tr,
                ),
              ),
            ],
          ),
          const SizedBox(height: TSizes.defaultSpace),

          // Condition + Fuel
          Row(
            children: [
              Expanded(
                child: DropDownFieldWithTitle(
                  label: TTexts.vehicleCondition.tr,
                  items: [
                    TTexts.conditionExcellent.tr,
                    TTexts.conditionGood.tr,
                    TTexts.conditionAverage.tr,
                    TTexts.conditionNeedsRepair.tr,
                  ],
                  onChanged: (value) {
                    controller.condition.value = value!;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropDownFieldWithTitle(
                  label: TTexts.fuelType.tr,
                  items: [
                    TTexts.fuelPetrol.tr,
                    TTexts.fuelDiesel.tr,
                    TTexts.fuelHybrid.tr,
                    TTexts.fuelElectric.tr,
                  ],
                  onChanged: (value) {
                    controller.fuelType.value = value!;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: TSizes.defaultSpace),

          // Addons
          Obx(
                () => Wrap(
              spacing: 8,
              children: controller.addons.keys.map((k) {
                return FilterChip(
                  label: Text(k),
                  selected: controller.addons[k]!,
                  onSelected: (s) => controller.addons[k] = s,
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: TSizes.defaultSpace),
          PrimaryButton(
            buttonBackgroundColor: TColors.primary,
            radius: 100,
            loading: controller.loading,
            title: controller.loading.value
                ? TTexts.calculating.tr
                : TTexts.calculateApproximatePrice.tr,
            onPressed: controller.loading.value ? null : controller.estimatePrice,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyField({
    required TextEditingController controller,
    required String label,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(labelText: label, prefixText: "\$ "),
          keyboardType: TextInputType.number,
          onChanged: onChanged,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (value) =>
              TValidator.validatePositiveNumber(label, value),
        ),
      ],
    );
  }
}
