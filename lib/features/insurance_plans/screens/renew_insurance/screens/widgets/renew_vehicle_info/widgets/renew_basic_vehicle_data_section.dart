import 'package:alama/common/widgets/text_fields/date_picker_field.dart';
import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import 'package:alama/common/widgets/text_fields/number_field.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/text_fields/drop_down_field_with_title.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../../../../utils/local_storage/storage_utility.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_vehicle_info_controller.dart';

class RenewBasicVehicleDataSection extends StatelessWidget {
  const RenewBasicVehicleDataSection({super.key});

  void _saveToStorage(String key, TextEditingController controller) {
    TLocalStorage().saveData(key, controller.text.trim());
  }
  @override
  Widget build(BuildContext context) {
    final controller = RenewVehicleInfoController.instance;

    final List<String> vehicleBrands = [
      TTexts.toyota.tr,
      TTexts.nissan.tr,
      TTexts.ford.tr,
      TTexts.hyundai.tr,
      TTexts.bmw.tr,
    ];

    final List<String> vehicleTypes = [
      TTexts.sedan.tr,
      TTexts.suv.tr,
      TTexts.truck.tr,
      TTexts.hatchback.tr,
      TTexts.van.tr,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropDownFieldWithTitle(
          label: TTexts.brand.tr,
          items: vehicleBrands,
          onChanged: (value) {
            controller.selectedBrand.value = value!;
            TLocalStorage().saveData("VEHICLE_SELECTED_BRAND", value);
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        DropDownFieldWithTitle(
          label: TTexts.type.tr,
          items: vehicleTypes,
          onChanged: (value) {
            controller.selectedType.value = value!;
            TLocalStorage().saveData("VEHICLE_SELECTED_TYPE", value);
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        MaskedTextField(
          controller: controller.vehicleColorController,
          label: TTexts.vehicleColor.tr,
          onChanged: (vale) => _saveToStorage("VEHICLE_COLOR", controller.vehicleColorController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        DatePickerField(
          enablePastDates: true,
          lastDate: DateTime.now(),
          controller: controller.manufactureYearController,
          label: TTexts.manufactureYear.tr,
          saveKey: "MANUFACTURE_YEAR",
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        NumberField(
          controller: controller.seatCountController,
          label: TTexts.seatCount.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_SEAT_COUNT", controller.seatCountController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        NumberField(
          controller: controller.passengerCountController,
          label: TTexts.passengerCount.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_PASSENGER_COUNT", controller.passengerCountController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        _buildDecimalField(controller:controller.tonnageController,label:  TTexts.tonnage.tr,onChanged: (value)=>_saveToStorage("VEHICLE_TONNAGE", controller.tonnageController)),
        const SizedBox(height: TSizes.spaceBtwSections),

        _buildCurrencyField(
         controller:  controller.currentPriceController,
        label:   TTexts.currentPrice.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_CURRENT_PRICE", controller.currentPriceController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        _buildCurrencyField(
        controller:   controller.insuranceAmountController,
         label:  TTexts.insuranceAmount.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_INSURANCE_AMOUNT", controller.insuranceAmountController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.trafficNumberController,
          label: TTexts.trafficNumber.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_TRAFFIC_NUMBER", controller.trafficNumberController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.engineNumberController,
          label: TTexts.engineNumber.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_ENGINE_NUMBER", controller.engineNumberController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.chassisNumberController,
          label: TTexts.chassisNumber.tr,
          onChanged: (value)=>_saveToStorage("VEHICLE_CHASSIS_NUMBER", controller.chassisNumberController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.vehicleSearchCertificate.tr),
        const SizedBox(height: TSizes.md),
        GestureDetector(
          onTap: () {
            Get.bottomSheet(
              UploadPhoto(
                onCameraUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(
                    ImageSource.camera,
                  );
                  if (photo != null) {
                    controller.isFileImage.value = true;
                    controller.fileImages.value = photo;
                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
              ),
            );
          },
          child: DottedBorder(
            options: RoundedRectDottedBorderOptions(
              color: TColors.primary,
              dashPattern: const [2, 2],
              strokeWidth: 1,
              padding: EdgeInsets.zero,
              radius: Radius.circular(TSizes.md),
            ),
            child: Obx(
                  () => controller.isFileImage.value
                  ? Padding(
                padding: const EdgeInsets.all(TSizes.xs),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(
                    Radius.circular(TSizes.md),
                  ),
                  child: Image(
                    fit: BoxFit.fill,
                    width: double.infinity,

                    image:
                    FileImage(controller.fileImages.value!)
                    as ImageProvider,
                  ),
                ),
              )
                  : Container(
                width: double.infinity,
                padding: EdgeInsetsDirectional.all(TSizes.md),
                decoration: BoxDecoration(
                  color: TColors.softGrey,
                  borderRadius: BorderRadius.all(
                    Radius.circular(TSizes.md),
                  ),
                ),
                child: Column(
                  children: [
                    SvgPicture.asset(
                      TIcons.platNumberIcon,
                      height: 56,
                      width: 56,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        TColors.grey,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(height: TSizes.md),
                    Center(
                      child: Text(
                        textAlign: TextAlign.center,
                        TTexts.uploadVehicleSearchCertificate.tr,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildDecimalField(
      {required TextEditingController controller, required String label, Function(String)? onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(labelText: label),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: onChanged,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
          ],
          validator: (value) => TValidator.validatePositiveNumber(label, value),
        ),
      ],
    );
  }

  Widget _buildCurrencyField({required TextEditingController controller, required String label, Function(String)? onChanged}) {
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
          validator: (value) => TValidator.validatePositiveNumber(label, value),
        ),
      ],
    );
  }
}
