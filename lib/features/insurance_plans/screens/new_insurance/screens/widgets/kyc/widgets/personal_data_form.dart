import 'package:alama/common/widgets/images/upload_field.dart';
import 'package:alama/common/widgets/text_fields/date_picker_field.dart';
import 'package:alama/common/widgets/text_fields/masked_text_field.dart';
import 'package:alama/common/widgets/text_fields/number_field.dart';
import 'package:alama/common/widgets/text_fields/phone_input_field.dart';
import 'package:alama/utils/local_storage/storage_utility.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../../../common/widgets/images/upload_pic.dart';
import '../../../../../../../../common/widgets/text_fields/drop_down_field_with_title.dart';
import '../../../../../../../../common/widgets/texts/custom_radio_button_group.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';
import '../../../../../../../../utils/local_storage/user_local_db.dart';
import '../../../../../../../../utils/popups/general_popups/change_birth_date_popup.dart';
import '../../../../../../../../utils/validators/validation.dart';
import '../../../../../../controllers/new_insurance_controllers/kyc_form_controller.dart';
import '../../../../../../controllers/new_insurance_controllers/new_insurance_form_controller.dart';

class PersonalDataForm extends StatelessWidget {
  const PersonalDataForm({super.key});

  void _saveToStorage(String fieldName, TextEditingController controller) {
    UserLocalDB().saveOneField(fieldName.toString(), controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final controller = KycFormController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Customer Info
        MaskedTextField(
          controller: controller.nameController,
          label: TTexts.customerName.tr,
          onChanged: (value) =>  _saveToStorage("fullName", controller.nameController)
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.nationalityController,
          label: TTexts.nationality.tr,
          onChanged: (value) => _saveToStorage("nationality", controller.nationalityController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        Text(TTexts.dobTitle.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.dateOfBirthController,
          decoration: InputDecoration(labelText: TTexts.dobTitle.tr),
          keyboardType: TextInputType.datetime,
          textInputAction: TextInputAction.next,
          readOnly: true,
          onTap: () {
            showDialog(
              context: context,
              builder: (context) =>  ChangeBirthDatePopUpForm(controller:controller.dateOfBirthController,onPressed: () {
                _saveToStorage("dateOfBirth", controller.dateOfBirthController);
                Get.back();
              },),
            );
          },
          onChanged: (value) => _saveToStorage("dateOfBirth", controller.dateOfBirthController),
          validator: (value) => TValidator.validateEmptyText(TTexts.dobTitle.tr, value),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),

        Text(TTexts.idDocument.tr, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: TSizes.md),
        NumberField(controller: controller.nationalIdNumberController, label: TTexts.nationalIDNumber.tr, onChanged: (value) => _saveToStorage("nationalId", controller.nationalIdNumberController)),
        const SizedBox(height: TSizes.spaceBtwSections),
        UploadField(
          title: TTexts.uploadNationalNumberId.tr,
          iconPath: TIcons.idIcon,
          isFileSelected: controller.isNationalIdNumberFileImage,
          file: controller.nationalIdNumberImages,
          onTap: () {
            Get.bottomSheet(
              UploadPhoto(
                onCameraUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(ImageSource.camera);
                  if (photo != null) {
                    controller.isNationalIdNumberFileImage.value = true;
                    controller.nationalIdNumberImages.value = photo;

                    TLocalStorage().saveData("IS_NATIONAL_ID_NUMBER_FILE_IMAGE", true);
                    TLocalStorage().saveData("NATIONAL_ID_NUMBER_IMAGE", photo.path);

                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
                onGalleryUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(ImageSource.gallery);
                  if (photo != null) {
                    controller.isNationalIdNumberFileImage.value = true;
                    controller.nationalIdNumberImages.value = photo;
                    TLocalStorage().saveData("IS_NATIONAL_ID_NUMBER_FILE_IMAGE", true);
                    TLocalStorage().saveData("NATIONAL_ID_NUMBER_IMAGE", photo.path);
                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
              ),
            );
          },
          errorText: controller.nationalIdErrorText,
          validator: (file) {
            if (file == null) {
              return Get.locale == arabic
                  ? "يرجى تحميل وثيقة الرقم الوطني"
                  : "Please upload the National ID file!";
            }
            return null; // ✅ valid case
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        DropDownFieldWithTitle(
          label: TTexts.documentType.tr,
          items: NewInsuranceFormController.instance.allDropDownModels.value.idTypes
              .map((e) {
            controller.selectedDocumentTypeID.value=e.id;
            return Get.locale?.languageCode == "ar"
              ? e.nameAr
              : (e.nameEn ?? e.nameAr);
              })
              .toList(),
          validate: true,

          onChanged: controller.updateSelectedDocumentType,
        ),
        const SizedBox(height: TSizes.spaceBtwSections),
        UploadField(
          title: TTexts.uploadId.tr,
          iconPath: TIcons.idIcon,
          isFileSelected: controller.isDocumentFileImage,
          file: controller.documentFileImages,
          onTap: () {
            Get.bottomSheet(
              UploadPhoto(
                onCameraUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(ImageSource.camera);
                  if (photo != null) {
                    controller.isDocumentFileImage.value = true;
                    controller.documentFileImages.value = photo;
                    TLocalStorage().saveData("IS_DOCUMENT_FILE_IMAGE", true);
                    TLocalStorage().saveData("DOCUMENT_FILE_IMAGE", photo.path);
                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
                onGalleryUpload: () async {
                  final photo = await THelperFunctions.uploadPicture(ImageSource.gallery);
                  if (photo != null) {
                    controller.isDocumentFileImage.value = true;
                    controller.documentFileImages.value = photo;
                    TLocalStorage().saveData("IS_DOCUMENT_FILE_IMAGE", true);
                    TLocalStorage().saveData("DOCUMENT_FILE_IMAGE", photo.path);
                  } else {
                    THelperFunctions.showAlert(TTexts.imageNotTake.tr, "");
                  }
                },
              ),
            );
          },
          errorText: controller.documentFileErrorText,
          validator: (file) {
            if (file == null) {
              return Get.locale == arabic
                  ? "يرجى تحميل وثيقة"
                  : "Please upload the ID file!";
            }
            return null;
          },
        ),

        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.documentNumberController,
          label: TTexts.documentNumber.tr,
          onChanged: (value) => TLocalStorage().saveData("DOC_NUMBER", controller.documentNumberController.text),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.placeOfIssueController,
          label: TTexts.placeOfIssue.tr,
          onChanged: (value) => _saveToStorage("issuePlace", controller.placeOfIssueController),

        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        DatePickerField(
          controller: controller.releaseDateController,
          label: TTexts.releaseDate.tr,
          enablePastDates: true,
          lastDate: DateTime.now(),
          saveKey: "issueDate",
          onChanged: (value) => _saveToStorage("issueDate", controller.releaseDateController),
          onPressed: () {
            _saveToStorage("issueDate", controller.releaseDateController);
            Get.back();
          },
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        DatePickerField(
          controller: controller.expirationDateController,
          label: TTexts.expirationDate.tr,
          saveKey: "expiryDate",
          onChanged: (value) => _saveToStorage("expiryDate", controller.expirationDateController),
          onPressed: () {
            _saveToStorage("expiryDate", controller.expirationDateController);
            Get.back();
          },

        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.residentialAddress.tr, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: TSizes.md),

        MaskedTextField(
          controller: controller.cityController,
          label: TTexts.city.tr,
          onChanged: (value) => _saveToStorage("city", controller.cityController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.stateController,
          label: TTexts.state.tr,
          onChanged: (value) => _saveToStorage("state", controller.stateController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.areaController,
          label: TTexts.area.tr,
          onChanged: (value) => _saveToStorage("area", controller.areaController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.streetController,
          label: TTexts.street.tr,
          onChanged: (value) => _saveToStorage("street", controller.streetController),
        ),
        const SizedBox(height: TSizes.spaceBtwSections),

        MaskedTextField(
          controller: controller.buildingNumberController,
          label: TTexts.buildingNumber.tr,
          onChanged: (value) => _saveToStorage("buildingNumber", controller.buildingNumberController),
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.accommodationType.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),

        Obx(
        ()=> CustomRadioButtonGroup(
            options: [TTexts.owner.tr, TTexts.rent.tr],
            selectedIndex: controller.accommodationTypeIndex.value,
            onChanged: (index) {
              debugPrint("Selected index: $index");
              controller.accommodationTypeIndex.value = index;
              if (index == 0) {
                UserLocalDB().saveOneField("residenceType", "owner");
              }else{
                UserLocalDB().saveOneField("residenceType", "rent");
              }
            },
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
        Text(TTexts.phoneNumber.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        PhoneInputField(
          controller: controller.phoneEditingController,
          selectedCountryCode: controller.countryCode,
          onChanged: (value) => _saveToStorage("phone", controller.phoneEditingController),
          onCountryPicked: (picked) {
            debugPrint("Country picked: ${picked.dialCode}");
          },
        ),

        const SizedBox(height: TSizes.spaceBtwSections),
        Text(TTexts.email.tr, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: TSizes.md),
        TextFormField(
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: TTexts.email.tr,
            hintText: TTexts.enterYourEmail.tr,
          ),
          textInputAction: TextInputAction.next,
          onChanged: (value) => _saveToStorage("email", controller.emailController),
          validator: TValidator.validateEmail,
        ),
      ],
    );
  }
}
