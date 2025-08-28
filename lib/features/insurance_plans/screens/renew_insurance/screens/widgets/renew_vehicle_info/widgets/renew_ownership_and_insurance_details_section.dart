import 'package:intl/intl.dart';

import '../../../../../../../../common/widgets/custom_shapes/dropDown/custom_drop_down_field.dart';
import '../../../../../../../../common/widgets/layouts/yes_no_question.dart';
import '../../../../../../../../common/widgets/texts/custom_radio_text_button.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/renew_insurance_controllers/renew_vehicle_info_controller.dart';

class RenewOwnershipAndInsuranceDetailsSection extends StatelessWidget {
  const RenewOwnershipAndInsuranceDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RenewVehicleInfoController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(TTexts.isCarRegisteredInYourName.tr),
        const SizedBox(height: TSizes.md),
        Row(
          children: [
            Obx(() => CustomRadioButton(
              text: TTexts.yes.tr,
              index: 1,
              selectedIndex: controller.isCarRegisteredWithYourNameOption.value,
              onPressed: () => controller.isCarRegisteredWithYourNameOption.value = 1,
            )),
            const SizedBox(width: TSizes.spaceBtwSections),
            Obx(() => CustomRadioButton(
              text: TTexts.no.tr,
              index: 0,
              selectedIndex: controller.isCarRegisteredWithYourNameOption.value,
              onPressed: () => controller.isCarRegisteredWithYourNameOption.value = 0,
            )),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        Text(TTexts.insuranceType.tr),
        const SizedBox(height: TSizes.md),
        CustomDropDownField(
          items: [TTexts.fullInsurance.tr],
          hintText: TTexts.insuranceType.tr,
          onChanged: (value) => controller.insuranceType.value = value ?? '',
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.purposeOfUse.tr),
        const SizedBox(height: TSizes.md),
        CustomDropDownField(
          items: [
            TTexts.privateUse.tr,
            TTexts.freightTransport.tr,
            TTexts.passengerTransport.tr,
          ],
          hintText: TTexts.purposeOfUse.tr,
          onChanged: (value) {
            controller.numberOfPassengersContainerHeight.value =
            value == TTexts.passengerTransport.tr ? 100 : 0;
            controller.freightTransportTypeContainerHeight.value =
            value == TTexts.freightTransport.tr ? 100 : 0;
            return controller.selectedPurposeOfUse.value = value ?? '';
          },
        ),

        Obx(() => AnimatedContainer(
          width: TDeviceUtils.getScreenWidth(context),
          height: controller.numberOfPassengersContainerHeight.value,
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
                  controller: controller.licensedDriversController,
                  decoration: InputDecoration(
                    labelText: TTexts.passengerCount.tr,
                    hintText: "2",
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) => TValidator.validatePositiveNumber(
                    TTexts.passengerCount.tr,
                    value,
                  ),
                ),
              ],
            ),
          ),
        )),

        Obx(() => AnimatedContainer(
          width: TDeviceUtils.getScreenWidth(context),
          height: controller.freightTransportTypeContainerHeight.value,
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
                  controller: controller.licensedDriversController,
                  decoration: InputDecoration(
                    labelText: TTexts.freightType.tr,
                  ),
                  validator: (value) => TValidator.validatePositiveNumber(
                    TTexts.freightType.tr,
                    value,
                  ),
                ),
              ],
            ),
          ),
        )),

        const SizedBox(height: TSizes.spaceBtwSections),
        YesNoQuestion(
          text: TTexts.transportForFee.tr,
          selectedIndex: controller.doYouTransportGoods,
        ),
        YesNoQuestion(
          text: TTexts.transportHazardous.tr,
          selectedIndex: controller.transportHazardous,
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.licensedDrivers.tr),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.licensedDriversController,
          decoration: InputDecoration(
            labelText: TTexts.licensedDrivers.tr,
            hintText: "2",
          ),
          keyboardType: TextInputType.number,
          validator: (value) => TValidator.validatePositiveNumber(
            TTexts.licensedDrivers.tr,
            value,
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.garageAddress.tr),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.garageAddressController,
          decoration: InputDecoration(
            labelText: TTexts.garageAddress.tr,
            // hintText: "Dubai - Al Quoz",
          ),
          textInputAction: TextInputAction.next,
          validator: (value) => TValidator.validateEmptyText(
            TTexts.garageAddress.tr,
            value,
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.carsInGarage.tr),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.carsInGarageController,
          decoration: InputDecoration(
            labelText: TTexts.carsInGarage.tr,
            hintText: "3",
          ),
          keyboardType: TextInputType.number,
          validator: (value) => TValidator.validatePositiveNumber(
            TTexts.carsInGarage.tr,
            value,
          ),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        YesNoQuestion(
          text: TTexts.carInGoodCondition.tr,
          selectedIndex: controller.isCarInGoodCondition,
        ),
        YesNoQuestion(
          text: TTexts.hasIllness.tr,
          selectedIndex: controller.hasIllnessOrDisability,
        ),

        Obx(() => AnimatedContainer(
          width: TDeviceUtils.getScreenWidth(context),
          height: controller.hasIllnessOrDisability.value == 1 ? 200 : 0,
          margin: EdgeInsetsDirectional.only(
            bottom: controller.hasIllnessOrDisability.value == 1 ? TSizes.md : 0,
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
                  validator: (value) =>
                      TValidator.validateEmptyText(TTexts.disability.tr, value),
                ),
                const SizedBox(height: TSizes.md),
              ],
            ),
          ),
        )),

        YesNoQuestion(
          text: TTexts.hasConviction.tr,
          selectedIndex: controller.hasDriverBeenConvicted,
        ),
        YesNoQuestion(
          text: TTexts.carInsuredBefore.tr,
          selectedIndex: controller.wasCarInsuredBefore,
        ),

        Obx(() => AnimatedContainer(
          width: TDeviceUtils.getScreenWidth(context),
          height: controller.wasCarInsuredBefore.value == 1 ? 310 : 0,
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
                  validator: (value) => TValidator.validateEmptyText(
                    TTexts.insuranceCompany.tr,
                    value,
                  ),
                ),
                const SizedBox(height: TSizes.md),
                Text(TTexts.insuranceHistory.tr),
                const SizedBox(height: TSizes.md),
                TextFormField(
                  controller: controller.previousInsuranceDateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: TTexts.insuranceDate.tr,
                    hintText: TTexts.chooseDate.tr,
                  ),
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      controller.previousInsuranceDateController.text =
                          DateFormat('dd - MMMM - yyyy').format(picked);
                    }
                  },
                  validator: (value) =>
                      TValidator.validateEmptyText(TTexts.insuranceDate.tr, value),
                ),
                const SizedBox(height: TSizes.md),
                Text(TTexts.insuranceType.tr),
                const SizedBox(height: TSizes.md),
                CustomDropDownField(
                  items: [
                    TTexts.fullInsurance.tr,
                    TTexts.thirdParty.tr,
                  ],
                  hintText: TTexts.insuranceType.tr,
                  onChanged: (value) =>
                  controller.previousInsuranceType.value = value ?? '',
                ),
              ],
            ),
          ),
        )),
        const SizedBox(height: TSizes.spaceBtwSections),
      ],
    );
  }


}
