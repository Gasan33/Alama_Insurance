import 'package:alama/common/widgets/text_fields/date_picker_field.dart';
import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import 'package:alama/common/widgets/text_fields/number_field.dart';
import 'package:alama/utils/local_storage/insurance_local_db.dart';
import '../../../../../../../../common/widgets/layouts/yes_no_question.dart';
import '../../../../../../../../common/widgets/text_fields/drop_down_field_with_title.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/vehicle_info_local_db.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/new_insurance_controllers/vehicle_info_controller.dart';

class OwnershipAndInsuranceDetailsSection extends StatelessWidget {
  const OwnershipAndInsuranceDetailsSection({super.key});

  void _saveToStorage(String key, TextEditingController controller) {
    InsuranceInfoLocalDb().saveOneField(key, controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final controller = VehicleInfoController.instance;

    return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(TTexts.isCarRegisteredInYourName.tr),
          // const SizedBox(height: TSizes.md),
          YesNoQuestion(
            text: TTexts.isCarRegisteredInYourName.tr,
            selectedIndex: controller.isCarRegisteredWithYourName,
            saveKey: "isOwned",
            onPressed: ()=> VehicleInfoLocalDb().saveOneField(
              "isOwned",
              controller.isCarRegisteredWithYourName.value == 0
                  ? true
                  : false,
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),

          // Text(TTexts.insuranceType.tr),
          // const SizedBox(height: TSizes.md),
          DropDownFieldWithTitle(
            items: [TTexts.fullInsurance.tr],
            label: TTexts.insuranceType.tr,
            validate: true,
            initialItem: controller.insuranceType.value == ''?null:controller.insuranceType.value,
            onChanged: (value) {
              InsuranceInfoLocalDb().saveOneField("insuranceType", value);
               controller.insuranceType.value = value ?? '';
            },
          ),

          const SizedBox(height: TSizes.spaceBtwSections),
          // Text(TTexts.purposeOfUse.tr),
          // const SizedBox(height: TSizes.md),
          DropDownFieldWithTitle(
            items: [
              TTexts.privateUse.tr,
              TTexts.freightTransport.tr,
              TTexts.passengerTransport.tr,
            ],
            validate: true,
            label: TTexts.purposeOfUse.tr,
            initialItem: controller.selectedPurposeOfUse.value == ''?null:controller.selectedPurposeOfUse.value,
            onChanged: (value) {

              InsuranceInfoLocalDb().saveOneField("purposeOfUse", value);
               controller.selectedPurposeOfUse.value = value ?? '';
            },
          ),

          Obx(
            () => AnimatedContainer(
              width: TDeviceUtils.getScreenWidth(context),
              height: controller.selectedPurposeOfUse.value == TTexts.passengerTransport.tr?100:0,
              margin: EdgeInsetsDirectional.only(top: TSizes.md),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              color: Colors.transparent,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(TTexts.enterPassengerCount.tr),
                    const SizedBox(height: TSizes.md),
                    TextFormField(
                      controller: controller.numberOfPassengersController,
                      decoration: InputDecoration(
                        labelText: TTexts.passengerCount.tr,
                        hintText: "2",
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) => value==""?null:_saveToStorage(
                        "passengerCount",
                        controller.numberOfPassengersController,
                      ),
                      validator:
                          controller.selectedPurposeOfUse.value ==
                              TTexts.passengerTransport.tr
                          ? (value) => TValidator.validatePositiveNumber(
                              TTexts.passengerCount.tr,
                              value,
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Obx(
            () => AnimatedContainer(
              width: TDeviceUtils.getScreenWidth(context),
              height: controller.selectedPurposeOfUse.value==TTexts.freightTransport.tr?100:0,
              margin: EdgeInsetsDirectional.only(top: TSizes.md),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              color: Colors.transparent,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(TTexts.enterFreightType.tr),
                    const SizedBox(height: TSizes.md),
                    TextFormField(
                      controller: controller.freightTypeController,
                      decoration: InputDecoration(
                        labelText: TTexts.freightType.tr,
                      ),
                      onChanged: (value) => _saveToStorage(
                        "goodsType",
                        controller.freightTypeController,
                      ),
                      validator:
                          controller.selectedPurposeOfUse.value ==
                              TTexts.freightTransport.tr
                          ? (value) => TValidator.validateEmptyText(
                              TTexts.freightType.tr,
                              value,
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: TSizes.spaceBtwSections),
          YesNoQuestion(
            text: TTexts.transportForFee.tr,
            selectedIndex: controller.doYouTransportGoods,
            saveKey: "transportsGoodsOrPassengersForHire",
            onPressed: () => InsuranceInfoLocalDb().saveOneField(
              "transportsGoodsOrPassengersForHire",
              controller.doYouTransportGoods.value == 0 ? true : false,
            ),
          ),
          YesNoQuestion(
            text: TTexts.transportHazardous.tr,
            selectedIndex: controller.transportHazardous,
            saveKey: "isDangerousGoods",
            onPressed: () => InsuranceInfoLocalDb().saveOneField(
              "isDangerousGoods",
              controller.transportHazardous.value == 0 ? true : false,
            ),
          ),

          const SizedBox(height: TSizes.spaceBtwSections),
          // Text(TTexts.licensedDrivers.tr),
          // const SizedBox(height: TSizes.md),
          NumberField(
            controller: controller.licensedDriversController,

              label: TTexts.licensedDrivers.tr,

            // keyboardType: TextInputType.number,
            onChanged: (value) =>value==""?null: _saveToStorage(
              "specificDriverNames",
              controller.licensedDriversController,
            ),

          ),

          const SizedBox(height: TSizes.spaceBtwSections),
          // Text(TTexts.garageAddress.tr),
          // const SizedBox(height: TSizes.md),
          MaskedTextField(
            controller: controller.garageAddressController,
              label: TTexts.garageAddress.tr,

            onChanged: (value) => VehicleInfoLocalDb().saveOneField(
              "garageAddress",
              value.toString(),
            ),
            validate: true,
          ),

          const SizedBox(height: TSizes.spaceBtwSections),
          // Text(TTexts.carsInGarage.tr),
          // const SizedBox(height: TSizes.md),
          NumberField(
            controller: controller.carsInGarageController,
              label: TTexts.carsInGarage.tr,

            onChanged: (value) => value==""?null:_saveToStorage(
              "garageVehicleCount",
              controller.carsInGarageController,
            ),

          ),

          const SizedBox(height: TSizes.spaceBtwSections),
          YesNoQuestion(
            text: TTexts.carInGoodCondition.tr,
            selectedIndex: controller.isCarInGoodCondition,
            saveKey: "isInGoodCondition",
            onPressed: () => VehicleInfoLocalDb().saveOneField(
              "isInGoodCondition",
              controller.isCarInGoodCondition.value == 0 ? true : false,
            ),
          ),
          YesNoQuestion(
            text: TTexts.hasIllness.tr,
            selectedIndex: controller.hasIllnessOrDisability,
            saveKey: "hasDriverOrOwnerDisability",
            onPressed: () => InsuranceInfoLocalDb().saveOneField(
              "hasDriverOrOwnerDisability",
              controller.hasIllnessOrDisability.value == 0 ? true : false,
            ),
          ),

          Obx(
            () => AnimatedContainer(
              width: TDeviceUtils.getScreenWidth(context),
              height: controller.hasIllnessOrDisability.value == 0 ? 200 : 0,
              margin: EdgeInsetsDirectional.only(
                bottom: controller.hasIllnessOrDisability.value == 0
                    ? TSizes.md
                    : 0,
              ),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              color: Colors.transparent,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(TTexts.mentionDisability.tr),
                    const SizedBox(height: TSizes.md),
                    TextFormField(
                      controller: controller.disabilityController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        labelText: TTexts.disability.tr,
                      ),
                      onChanged: (value) => _saveToStorage(
                        "disabilityOrIllness",
                        controller.disabilityController,
                      ),
                      validator: controller.hasIllnessOrDisability.value == 0
                          ? (value) => TValidator.validateEmptyText(
                              TTexts.disability.tr,
                              value,
                            )
                          : null,
                    ),
                    const SizedBox(height: TSizes.md),
                  ],
                ),
              ),
            ),
          ),

          YesNoQuestion(
            text: TTexts.hasConviction.tr,
            selectedIndex: controller.hasDriverBeenConvicted,
            saveKey: "hasCriminalRecord",
            onPressed: () => InsuranceInfoLocalDb().saveOneField(
              "hasCriminalRecord",
              controller.hasDriverBeenConvicted.value == 0 ? true : false,
            ),
          ),
          YesNoQuestion(
            text: TTexts.carInsuredBefore.tr,
            selectedIndex: controller.wasCarInsuredBefore,
            saveKey: "wasVehiclePreviouslyInsured",
            onPressed: () => InsuranceInfoLocalDb().saveOneField(
              "wasVehiclePreviouslyInsured",
              controller.wasCarInsuredBefore.value == 0 ? true : false,
            ),
          ),

          Obx(
            () => AnimatedContainer(
              width: TDeviceUtils.getScreenWidth(context),
              height: controller.wasCarInsuredBefore.value == 0 ? 400 : 0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              color: Colors.transparent,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(TTexts.insuranceCompany.tr),
                    const SizedBox(height: TSizes.md),
                    TextFormField(
                      controller: controller.previousInsuranceCompanyController,
                      decoration: InputDecoration(
                        labelText: TTexts.insuranceCompany.tr,
                      ),
                      onChanged: (value) => _saveToStorage(
                        "previousInsuranceCompany",
                        controller.previousInsuranceCompanyController,
                      ),
                      validator: controller.wasCarInsuredBefore.value == 0
                          ? (value) => TValidator.validateEmptyText(
                              TTexts.insuranceCompany.tr,
                              value,
                            )
                          : null,
                    ),
                    const SizedBox(height: TSizes.md),
                    Text(TTexts.insuranceHistory.tr),
                    const SizedBox(height: TSizes.md),
                    DatePickerField(
                      enablePastDates: true,
                      lastDate: DateTime.now(),
                      controller: controller.previousInsuranceDateController,
      validate:controller.wasCarInsuredBefore.value == 0?true :false,
                      label: TTexts.insuranceDate.tr,
                      saveKey: "previousInsuranceDate",
                      onChanged: (value) => _saveToStorage(
                        "previousInsuranceDate",
                        controller.previousInsuranceDateController,
                      ),
                      onPressed: (){
                        _saveToStorage(
                          "previousInsuranceDate",
                          controller.previousInsuranceDateController,
                        );
                        Get.back();

                      },

                    ),

                    // TextFormField(
                    //   controller: controller.previousInsuranceDateController,
                    //   readOnly: true,
                    //   decoration: InputDecoration(
                    //     labelText: TTexts.insuranceDate.tr,
                    //     hintText: TTexts.chooseDate.tr,
                    //   ),
                    //   onTap: () async {
                    //     DateTime? picked = await showDatePicker(
                    //       context: context,
                    //       initialDate: DateTime.now(),
                    //       firstDate: DateTime(1900),
                    //       lastDate: DateTime.now(),
                    //     );
                    //     if (picked != null) {
                    //       controller.previousInsuranceDateController.text =
                    //           DateFormat('dd - MMMM - yyyy').format(picked);
                    //     }
                    //   },
                    //   onChanged: (value) => _saveToStorage(
                    //     "previousInsuranceDate",
                    //     controller.previousInsuranceDateController,
                    //   ),
                    //   validator: controller.wasCarInsuredBefore.value == 1
                    //       ? (value) => TValidator.validateEmptyText(
                    //           TTexts.insuranceDate.tr,
                    //           value,
                    //         )
                    //       : null,
                    // ),
                    const SizedBox(height: TSizes.md),
                    // Text(TTexts.insuranceType.tr),
                    // const SizedBox(height: TSizes.md),
                    DropDownFieldWithTitle(
                      items: [TTexts.fullInsurance.tr, TTexts.thirdParty.tr],
                      label: TTexts.insuranceType.tr,
                      validate: controller.wasCarInsuredBefore.value == 0
                          ? true
                          : false,
                      initialItem: controller.previousInsuranceType.value == ''?null:controller.previousInsuranceType.value,
                      onChanged: (value) {
                        InsuranceInfoLocalDb().saveOneField(
                          "previousInsuranceType",
                          value,
                        );
                         controller.previousInsuranceType.value =
                            value ?? '';
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),
        ],

    );
  }
}
