import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import 'package:alama/common/widgets/text_fields/number_field.dart';
import 'package:alama/utils/local_storage/vehicle_info_local_db.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/images/upload_field.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/text_fields/drop_down_field_with_title.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../../../../utils/local_storage/storage_utility.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/new_insurance_controllers/vehicle_info_controller.dart';

class BasicVehicleDataSection extends StatelessWidget {
  const BasicVehicleDataSection({super.key});

  void _saveToStorage(String key, TextEditingController controller) {
    VehicleInfoLocalDb().saveOneField(key.toString(), controller.text.trim().toString());
  }
  @override
  Widget build(BuildContext context) {
    final controller = VehicleInfoController.instance;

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
          validate: true,
          initialItem: controller.selectedBrand.value == "" ? null : controller.selectedBrand.value,
          onChanged: (value) {
            controller.selectedBrand.value = value!;
            VehicleInfoLocalDb().saveOneField("brand", value);
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        DropDownFieldWithTitle(
          label: TTexts.type.tr,
          items: vehicleTypes,
          validate: true,
          initialItem: controller.selectedType.value == "" ? null : controller.selectedType.value,
          onChanged: (value) {
            controller.selectedType.value = value!;
            VehicleInfoLocalDb().saveOneField("model", value);
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        MaskedTextField(
          controller: controller.vehicleColorController,
          label: TTexts.vehicleColor.tr,
          onChanged: (vale) => _saveToStorage("color", controller.vehicleColorController),
          validate: true,
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        NumberField(
          controller: controller.manufactureYearController,
          label: TTexts.manufactureYear.tr,
          onChanged: (value)=> value==""?null:_saveToStorage("manufacturingYear", controller.manufactureYearController),

        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        NumberField(
          controller: controller.seatCountController,
          label: TTexts.seatCount.tr,
          onChanged: (value)=> value==""?null:_saveToStorage("seatCount", controller.seatCountController),

        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        NumberField(
          controller: controller.passengerCountController,
          label: TTexts.passengerCount.tr,
          onChanged: (value)=>value==""?null:_saveToStorage("passengerCapacity", controller.passengerCountController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        _buildDecimalField(controller:controller.tonnageController,label:  TTexts.tonnage.tr,onChanged: (value)=>value==""?null:_saveToStorage("truckLoadTon", controller.tonnageController)),
        const SizedBox(height: TSizes.spaceBtwSections),

        _buildCurrencyField(
         controller:  controller.currentPriceController,
        label:   TTexts.currentPrice.tr,
          onChanged: (value)=>value==""?null:_saveToStorage("estimatedValue", controller.currentPriceController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        _buildCurrencyField(
        controller:   controller.insuranceAmountController,
         label:  TTexts.insuranceAmount.tr,
          onChanged: (value)=>value==""?null:_saveToStorage("requestedInsuranceAmount", controller.insuranceAmountController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.trafficNumberController,
          label: TTexts.trafficNumber.tr,
          onChanged: (value)=>_saveToStorage("trafficNumber", controller.trafficNumberController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.engineNumberController,
          label: TTexts.engineNumber.tr,
          onChanged: (value)=>_saveToStorage("engineNumber", controller.engineNumberController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.chassisNumberController,
          label: TTexts.chassisNumber.tr,
          onChanged: (value)=>_saveToStorage("chassisNumber", controller.chassisNumberController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        // Text(TTexts.vehicleSearchCertificate.tr),
        // const SizedBox(height: TSizes.md),
        MaskedTextField(
          controller: controller.vehicleSearchCertificateController,
          label: TTexts.vehicleSearchCertificate.tr,
          onChanged: (value)=>_saveToStorage("vehiclePossessionCertificate", controller.vehicleSearchCertificateController),
        ),
        const SizedBox(height: TSizes.md),
        UploadField(
          title: TTexts.uploadVehicleSearchCertificate.tr,
          iconPath: TIcons.idIcon,
          isFileSelected: controller.hasVehicleSearchCertificateImage,
          file: controller.vehicleSearchCertificateFile,
          onTap: () {
            Get.bottomSheet(
              UploadPhoto(
                onCameraUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(
                    ImageSource.camera,
                  );
                  if (photo != null) {
                    controller.hasVehicleSearchCertificateImage.value = true;
                    controller.vehicleSearchCertificateFile.value = photo;
                    await TLocalStorage().saveData("IS_VEHICLE_SEARCH_CERTIFICATE_UPLOADED", true);
                    await TLocalStorage().saveData("VEHICLE_SEARCH_CERTIFICATE", photo.path);
                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
                onGalleryUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(
                    ImageSource.gallery,
                  );
                  if (photo != null) {
                    controller.hasVehicleSearchCertificateImage.value = true;
                    controller.vehicleSearchCertificateFile.value = photo;
                    await TLocalStorage().saveData("IS_VEHICLE_SEARCH_CERTIFICATE_UPLOADED", true);
                    await TLocalStorage().saveData("VEHICLE_SEARCH_CERTIFICATE", photo.path);
                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
              ),
            );
          },
          errorText: controller.vehicleSearchCertificateErrorText,
          validator: (file) {
            if (file == null) return TTexts.uploadVehicleSearchCertificate.tr;
            return null;
          },
        ),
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
