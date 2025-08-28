import 'dart:io';
import 'package:alama/data/services/exporter.dart'
    show FormState, TextEditingController, Color, TTexts, debugPrint, arabic;
import 'package:alama/features/authentication/controllers/user_controller.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart' show GlobalKey;
import 'package:get/get.dart';
import 'package:signature/signature.dart';
import '../../../../utils/local_storage/storage_utility.dart';
import '../../../authentication/models/user/user_model.dart';

class KycFormController extends GetxController {
  static KycFormController get instance => Get.find();

  final kycFormKey = GlobalKey<FormState>();
  late final UserModel user;



  // Text Editing Controllers
  final nameController = TextEditingController();
  final nationalityController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final nationalIdNumberController = TextEditingController();
  final documentNumberController = TextEditingController();
  final placeOfIssueController = TextEditingController();
  final releaseDateController = TextEditingController();
  final expirationDateController = TextEditingController();
  final emailController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final areaController = TextEditingController();
  final streetController = TextEditingController();
  final buildingNumberController = TextEditingController();
  final phoneEditingController = TextEditingController();
  final professionController = TextEditingController();
  final positionController = TextEditingController();
  final yearsInJobController = TextEditingController();
  final employerNameController = TextEditingController();
  final employerAddressController = TextEditingController();
  final employerPhoneController = TextEditingController();
  final employerEmailController = TextEditingController();
  final activityNatureController = TextEditingController();
  final expectedInstallmentAmountController = TextEditingController();
  final politicalPositionDescriptionController = TextEditingController();
  final applicantNameController = TextEditingController();
  final customerCodeController = TextEditingController();
  final RxBool loading=false.obs;

  // Reactive Fields
  final RxInt accommodationTypeIndex = (-1).obs;
  var countryPicker = const FlCountryCodePicker();
  final Rx<CountryCode?> countryCode = Rx<CountryCode?>(null);
  final Rx<CountryCode?> countryCode2 = Rx<CountryCode?>(null);
  final RxInt realBeneficiaryIndex = 0.obs;
  final RxInt politicalPositionIndex = 0.obs;
  final RxBool hasIdDocumentCopy = false.obs;
  final RxBool hasOtherSupportingDocuments = false.obs;
  String selectedCountryCode = '+249';
  final RxString sourceOfFunds = ''.obs;

  // File pickers
  final RxBool isDocumentFileImage = false.obs;
  final Rx<File?> documentFileImages = File("").obs;
  final RxBool isDriverLicenseFileImage = false.obs;
  final Rx<File?> driverLicenseFileImages = File("").obs;
  final RxBool isNationalIdNumberFileImage = false.obs;
  final Rx<File?> nationalIdNumberImages = File("").obs;

  final RxString nationalIdErrorText = ''.obs;
  final RxString documentFileErrorText = ''.obs;
  final RxString driverLicenseErrorText = ''.obs;

  final Rx<int> selectedDocumentTypeID=(-1).obs;
  RxString selectedDocumentType = ''.obs;

  void updateSelectedDocumentType(String? value) {
    if (value != null) {
      selectedDocumentType.value = value;
      TLocalStorage().saveData("SELECTED_DOCUMENT_TYPE", value);
      update();
    }
  }

  // Signature
  final SignatureController applicantSignatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: const Color(0xFF000000),
    exportBackgroundColor: const Color(0xFFFFFFFF),
  );

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      loading.value=true;
      // documentTypes = NewInsuranceFormController.instance.allDropDownModels.value.idTypes
      //     .map((e) => Get.locale?.languageCode == "ar"
      //     ? e.nameAr
      //     : (e.nameEn ?? e.nameAr))
      //     .toList();
      final userController = Get.put(UserController());

      /// Ensure user is fetched first (in case it's not yet loaded)
      await userController.fetchUser();

      final userModel = userController.user.value;

      if (userModel.isNotEmpty) {
        user = userModel;
        _fillControllersFromUser(userModel);
      }
      loading.value=false;
    } catch (e) {
      loading.value=false;

      debugPrint("❌ Failed to load user data in KycFormController: $e");
    }
  }

  bool validateUploads() {
    bool isValid = true;

    // National ID check
    if (nationalIdNumberImages.value == null || nationalIdNumberImages.value!.path.isEmpty) {
      nationalIdErrorText.value = Get.locale == arabic
          ? "يرجى تحميل وثيقة الرقم الوطني"
          : "Please upload the National ID file!";
      isValid = false;
    } else {
      nationalIdErrorText.value = "";
    }

    // Document file check
    if (documentFileImages.value == null || documentFileImages.value!.path.isEmpty) {
      documentFileErrorText.value = Get.locale == arabic? "يرجى تحميل وثيقة"
        : "Please upload the ID file!";
      isValid = false;
    } else {
      documentFileErrorText.value = "";
    }

    // Driver license check (if needed)
    if (selectedDocumentType.value == TTexts.driverLicense.tr &&
        (driverLicenseFileImages.value == null || driverLicenseFileImages.value!.path.isEmpty)) {
      driverLicenseErrorText.value = "Driver license is required";
      isValid = false;
    } else {
      driverLicenseErrorText.value = "";
    }

    return isValid;
  }

  Future<bool> validateKycForm() async {
    final formValid = kycFormKey.currentState?.validate() ?? false;
    final uploadsValid = validateUploads();
    return formValid && uploadsValid;
  }


  Future<void> _fillControllersFromUser(UserModel userModel) async {
    nameController.text = userModel.fullName;
    nationalityController.text = userModel.nationality;
    dateOfBirthController.text = userModel.dateOfBirth;
    nationalIdNumberController.text = userModel.nationalId;
    // documentNumberController.text = userModel.nationalId;
    placeOfIssueController.text = userModel.issuePlace;
    releaseDateController.text = userModel.issueDate;
    expirationDateController.text = userModel.expiryDate;
    emailController.text = userModel.email;
    cityController.text = userModel.city;
    stateController.text = userModel.state;
    areaController.text = userModel.area;
    streetController.text = userModel.street;
    buildingNumberController.text = userModel.buildingNumber;
    phoneEditingController.text = userModel.phone;
    professionController.text = userModel.profession;
    positionController.text = userModel.jobTitle;
    yearsInJobController.text = userModel.yearsOfExperience.toString();
    employerNameController.text = userModel.employerName;
    employerAddressController.text = userModel.employerAddress;
    employerPhoneController.text = userModel.employerPhone;
    employerEmailController.text = userModel.employerEmail;
    activityNatureController.text = userModel.sourceOfFunds;
    expectedInstallmentAmountController.text = userModel
        .expectedAnnualPremiumAmount
        .toString();
    politicalPositionDescriptionController.text = userModel.selectPosition;
    applicantNameController.text = userModel.fullName;
    customerCodeController.text = userModel.customerCode;

    accommodationTypeIndex.value = userModel.residenceType == "owner" ? 0 : 1;
    realBeneficiaryIndex.value = userModel.isInsuranceBeneficiary ? 1 : 0;
    politicalPositionIndex.value = userModel.hasFirstDegreeRelativeGovJob
        ? 1
        : 0;

    selectedDocumentType.value =
        TLocalStorage().readData("SELECTED_DOCUMENT_TYPE") ?? '';
    documentNumberController.text=TLocalStorage().readData("DOC_NUMBER") ?? "";
    final documentPath = TLocalStorage().readData("DOCUMENT_FILE_IMAGE");
    if (documentPath != null) {
      final file = File(documentPath);
      if (await file.exists()) {
    documentFileImages.value = file;
    isDocumentFileImage.value = true;
    } else {
    // clear invalid storage
    TLocalStorage().removeData("DOCUMENT_FILE_IMAGE");
    }
    }
    final nationalIdPath = TLocalStorage().readData("NATIONAL_ID_NUMBER_IMAGE");
    if (nationalIdPath != null) {
      final file = File(nationalIdPath);
      if (await file.exists()) {
        nationalIdNumberImages.value = file;
        isNationalIdNumberFileImage.value = true;
      } else {
        // clear invalid storage
        TLocalStorage().removeData("NATIONAL_ID_NUMBER_IMAGE");
      }
    }
  }

  @override
  void onClose() {
    // Dispose all TextEditingControllers
    nameController.dispose();
    nationalityController.dispose();
    dateOfBirthController.dispose();
    nationalIdNumberController.dispose();
    documentNumberController.dispose();
    placeOfIssueController.dispose();
    releaseDateController.dispose();
    expirationDateController.dispose();
    emailController.dispose();
    cityController.dispose();
    stateController.dispose();
    areaController.dispose();
    streetController.dispose();
    buildingNumberController.dispose();
    phoneEditingController.dispose();
    professionController.dispose();
    positionController.dispose();
    yearsInJobController.dispose();
    employerNameController.dispose();
    employerAddressController.dispose();
    employerPhoneController.dispose();
    employerEmailController.dispose();
    activityNatureController.dispose();
    expectedInstallmentAmountController.dispose();
    politicalPositionDescriptionController.dispose();
    applicantNameController.dispose();
    customerCodeController.dispose();

    // Dispose signature controller
    applicantSignatureController.dispose();

    super.onClose();
  }
}
