import 'package:alama/data/repositories/app_images_repository/app_images_repository.dart';
import 'package:alama/data/repositories/drop_down_menus_repository/drop_down_models.dart';
import 'package:alama/features/authentication/models/user/user_model.dart';
import 'package:alama/features/insurance_plans/controllers/new_insurance_controllers/kyc_form_controller.dart';
import 'package:alama/features/insurance_plans/controllers/new_insurance_controllers/preview_and_evaluation_form_controller.dart';
import 'package:alama/features/insurance_plans/models/new_insurance_models/insurance_model.dart';
import 'package:alama/features/insurance_plans/models/new_insurance_models/vehicle_model.dart';
import 'package:alama/navigation_menu.dart';
import 'package:alama/utils/constants/image_strings.dart';
import 'package:alama/utils/local_storage/storage_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/feed_back_screens/success_screen.dart';
import '../../../../data/repositories/drop_down_menus_repository/drop_down_menus_repository.dart';
import '../../../../data/repositories/insurance/insurance_repository.dart';
import '../../../../data/repositories/user/user_repository.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/local_storage/insurance_local_db.dart';
import '../../../../utils/local_storage/user_local_db.dart';
import '../../../../utils/local_storage/vehicle_info_local_db.dart';
import '../../../../utils/popups/general_popups/loaders.dart';
import 'vehicle_info_controller.dart';

class NewInsuranceFormController extends GetxController {
  static NewInsuranceFormController get instance => Get.find();

  final pageController = PageController(keepPage: false);


  /// Observables
  RxBool buttonLoading = false.obs;
  RxInt currentPageIndex = 0.obs;
  RxInt selectedCardIndex = 0.obs;
  RxString checkInDateString = DateTime.now().toString().split(" ")[0].obs;
  RxString checkOutDateString = DateTime.now()
      .add(const Duration(days: 4))
      .toString()
      .split(" ")[0]
      .obs;
  RxString adultsString = "2".obs;
  RxString childrenString = "1".obs;
  RxString totalString = "3".obs;
  var checkInDate = DateTime.now().add(const Duration(days: 1)).obs;
  var checkOutDate = DateTime.now().add(const Duration(days: 4)).obs;
  RxBool underReview = true.obs;

  bool isEditing = false;
  var insuranceDetails = RxMap<String, double>({});
  final Rx<DropDownModels> allDropDownModels = DropDownModels.empty().obs;

  /// Update Page Index when Page Scroll
  void updatePageIndicator(int index) => currentPageIndex.value = index;

  /// Go to next page or handle final actions
  void nextPage() async {
    if (currentPageIndex.value == 0) {
      int nextIndex = isEditing ? 3 : currentPageIndex.value + 1;
      await submitKycForm(nextIndex);
    } else if (currentPageIndex.value == 1) {
      int nextIndex = isEditing ? 3 : currentPageIndex.value + 1;

      final controller = Get.put(VehicleInfoController());


      if (!await THelperFunctions.validateForm(controller.vehicleInfoFormKey)) {
        TLoaders.warningSnackBar(
          message: TTexts.msgFillRequiredFields.tr,
          title: TTexts.titleEmptyFields.tr,
        );
        return;
      }

      if (controller.applicantSignatureController.isEmpty) {
        controller.signatureIsEmpty.value = true;
        return;
      } else {
        controller.signatureIsEmpty.value = false;
      }

      if (!controller.privacyPolicy.value) {
        TLoaders.warningSnackBar(
          title: TTexts.acceptPrivacyPolicy.tr,
          message: TTexts.acceptPrivacyPolicyMessage.tr,
        );
        return;
      }
      _goToPage(nextIndex);
    } else if (currentPageIndex.value == 2) {
      /// Step before payment → Show Under Review Screen
      underReview.value = true;
      int nextIndex = isEditing ? 3 : currentPageIndex.value + 1;
      final controller = PreviewAndEvaluationFormController.instance;

      if (!await controller.validatePreviewAndEvaluationForm()) {
        TLoaders.warningSnackBar(
          message: TTexts.msgFillRequiredFields.tr,
          title: TTexts.titleEmptyFields.tr,
        );
        return;
      }
      submitInsuranceForm(nextIndex: nextIndex);
    } else if (currentPageIndex.value == 3) {
      /// Final Step → Success
      _completeProcess();
    } else {
      /// Normal Navigation
      int nextIndex = isEditing ? 3 : currentPageIndex.value + 1;
      _goToPage(nextIndex);
    }
  }

  /// Navigate to previous page
  void back() {
    int previousIndex = currentPageIndex.value - 1;
    if (previousIndex >= 0) {
      _goToPage(previousIndex);
    }
  }

  /// Jump to a specific page (edit mode)
  void goToPage(int index) {
    isEditing = true;
    _goToPage(index);
  }

  /// Internal: Navigate and save index
  void _goToPage(int index) {
    currentPageIndex.value = index;
    TLocalStorage().saveData("PAGE_INDEX", index);
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutSine,
    );
  }

  /// Internal: Final success action
  void _completeProcess() {
    currentPageIndex.value = 0;
    underReview.value = false;
    TLocalStorage().saveData("PAGE_INDEX", 0);

    Get.offAll(
      () => SuccessScreen(
        image: TImage.success,
        onPressed: () => Get.offAll(() => NavigationMenu()),
        title: "${TTexts.successfulTitle.tr}!",
        subTitle: TTexts.successfulSubTitle.tr,
      ),
    );
  }

  Future<void> submitKycForm(int nextIndex) async {
    final controller = KycFormController.instance;

    // ✅ Validate everything at once
    if (!await controller.validateKycForm()) {
      TLoaders.warningSnackBar(
        message: TTexts.msgFillRequiredFields.tr,
        title: TTexts.titleEmptyFields.tr,
      );
      return;
    }

    try {
      buttonLoading.value = true;
      UserModel? userModel = await UserLocalDB().getUserFromLocal();
      int id = userModel!.id;

      final response = await UserRepository().updateUserDetails(
        id: id,
        fullName: controller.nameController.text,
        nationality: controller.nationalityController.text,
        dateOfBirth: DateTime.parse(controller.dateOfBirthController.text),
        phone: controller.phoneEditingController.text,
        email: controller.emailController.text,
        nationalId: controller.nationalIdNumberController.text,
        issuePlace: controller.placeOfIssueController.text,
        issueDate: DateTime.parse(controller.releaseDateController.text),
        expiryDate: DateTime.parse(controller.expirationDateController.text),
        city: controller.cityController.text,
        state: controller.stateController.text,
        area: controller.areaController.text,
        street: controller.streetController.text,
        buildingNumber: controller.buildingNumberController.text,
        residenceType: '',
        profession: controller.professionController.text,
        jobTitle: controller.positionController.text,
        yearsOfExperience: int.parse(controller.yearsInJobController.text),
        employerName: controller.employerNameController.text,
        employerAddress: controller.employerAddressController.text,
        employerPhone: controller.employerPhoneController.text,
        employerEmail: controller.employerEmailController.text,
        financialActivityType: controller.activityNatureController.text,
        sourceOfFunds: controller.sourceOfFunds.value,
        expectedAnnualPremiumAmount: double.parse(
          controller.expectedInstallmentAmountController.text,
        ),
        isInsuranceBeneficiary: controller.realBeneficiaryIndex.value == 1,
        hasFirstDegreeRelativeGovJob:
            controller.politicalPositionIndex.value == 1,
        selectPosition: controller.politicalPositionDescriptionController.text,
        customerCode: controller.customerCodeController.text,
      );

      final nationalIdNumberImageResponse = await AppImagesRepository.instance
          .uploadUserImage(
            customerId: id,
            idType: 3,
            file: KycFormController.instance.nationalIdNumberImages.value!,
          );
      final documentTypeImageResponse = await AppImagesRepository.instance
          .uploadUserImage(
            customerId: id,
            idType: KycFormController.instance.selectedDocumentTypeID.value,
            file: KycFormController.instance.documentFileImages.value!,
          );

      buttonLoading.value = false;

      if (response['code'] == 200 &&
          documentTypeImageResponse['code'] == 200 &&
          nationalIdNumberImageResponse['code'] == 200) {
        _goToPage(nextIndex);
      } else {
        _goToPage(0);
        THelperFunctions.showError(response['message']);
      }
    } catch (e) {
      buttonLoading.value = false;
      THelperFunctions.handleException(e);
    }
  }

  Future<void> submitInsuranceForm({required int nextIndex}) async {
    try {
      buttonLoading.value = true;
      // UserModel? userModel = await UserLocalDB().getUserFromLocal();
      // int id = userModel!.id;
      VehicleModel? vehicleModel = await VehicleInfoLocalDb()
          .getVehicleInfoFromLocal();
      InsuranceModel? insuranceModel = await InsuranceInfoLocalDb()
          .getInsuranceInfoFromLocal();

      final response = await InsuranceRepository.instance
          .submitNewInsurancePlan(
            // customerId: id,
            brand: vehicleModel!.brand!,
            model: vehicleModel.model!,
            color: vehicleModel.color!,
            vehiclePossessionCertificate:
                vehicleModel.vehiclePossessionCertificate!,
            manufacturingYear: 0,
            seatCount: vehicleModel.seatCount!,
            passengerCapacity: vehicleModel.passengerCapacity!,
            truckLoadTon: vehicleModel.truckLoadTon!,
            estimatedValue: vehicleModel.estimatedValue!,
            requestedInsuranceAmount: vehicleModel.requestedInsuranceAmount!,
            trafficNumber: vehicleModel.trafficNumber!,
            engineNumber: vehicleModel.engineNumber!,
            chassisNumber: vehicleModel.chassisNumber!,
            isOwned: vehicleModel.isOwned!,
            isRegistered: vehicleModel.isRegistered!,
            garageAddress: vehicleModel.garageAddress!,
            isInGoodCondition: vehicleModel.isInGoodCondition!,
            insuranceType: insuranceModel!.insuranceType!,
            purposeOfUse: insuranceModel.purposeOfUse!,
            goodsType: insuranceModel.goodsType!,
            isForHire: insuranceModel.isForHire!,
            isDangerousGoods: insuranceModel.isDangerousGoods!,
            passengerCount: insuranceModel.passengerCount!,
            driverCount: insuranceModel.driverCount!,
            hasDriverOrOwnerDisability:
                insuranceModel.hasDriverOrOwnerDisability!,
            previousInsuranceCompany: insuranceModel.previousInsuranceCompany!,
            previousInsuranceDate: DateTime.parse(insuranceModel.previousInsuranceDate =="" ? DateTime.now().toString():insuranceModel.previousInsuranceDate!),
            previousInsuranceType: insuranceModel.previousInsuranceType!,
            wasPolicyCancelled: insuranceModel.wasPolicyCancelled!,
            wasPolicyRejected: insuranceModel.wasPolicyRejected!,
            wasPremiumIncreased: insuranceModel.wasPremiumIncreased!,
            wasLossShared: insuranceModel.wasLossShared!,
            specificDriverNames: insuranceModel.specificDriverNames!,
            coverageWar: insuranceModel.coverageWar!,
            coverageRiots: insuranceModel.coverageRiots!,

            insuranceStartDate: DateTime.parse(insuranceModel.insuranceStartDate!),
            insuranceEndDate: DateTime.parse(insuranceModel.insuranceEndDate!),
            transportsGoodsOrPassengersForHire:
                insuranceModel.transportsGoodsOrPassengersForHire!,
            garageVehicleCount: insuranceModel.garageVehicleCount!,
            disabilityOrIllness: insuranceModel.disabilityOrIllness!,
            hasCriminalRecord: insuranceModel.hasCriminalRecord!,
            wasVehiclePreviouslyInsured:
                insuranceModel.wasVehiclePreviouslyInsured!,
            wantsSpecificDriversDiscount:
                insuranceModel.wantsSpecificDriversDiscount!,
            coverageNaturalDisasters: insuranceModel.coverageNaturalDisasters!,
            accidentHistory: insuranceModel.accidentHistory!,
            additionalDriverCoverage: insuranceModel.additionalDriverCoverage!,
            passengerCoverage: insuranceModel.passengerCoverage!,
            passengerCoveredCount: insuranceModel.passengerCoveredCount!,
            radioCoverage: insuranceModel.radioCoverage!,
          );

      buttonLoading.value = false;
Get.put(VehicleInfoController());
      if (response['code'] == 200) {
        final vehicleSearchCertificateResponse = await AppImagesRepository
            .instance
            .uploadInsuranceImage(
              requestId: response["data"],
              file: VehicleInfoController
                  .instance
                  .vehicleSearchCertificateFile
                  .value!,
            );

        submitInsuranceImages(requestId: response["data"]);

        if (vehicleSearchCertificateResponse["code"] == 200) {
          buttonLoading.value = false;
          _goToPage(nextIndex);
        } else {
          buttonLoading.value = false;

          _goToPage(2);
          THelperFunctions.showError(response['message']);
        }
        buttonLoading.value = false;
      } else {
        THelperFunctions.showError(response['message']);
        _goToPage(1);
        buttonLoading.value = false;
      }
    } catch (e) {
      buttonLoading.value = false;
      THelperFunctions.handleException(e);
    }
  }

  Future<void> submitInsuranceImages({required int requestId}) async {
    try {
      final controller = PreviewAndEvaluationFormController.instance;
      buttonLoading.value = true;

      for (int i = 0; i < controller.fileImages.length; i++) {
        final file = controller.fileImages[i].value;
        if (file != null) {
          await AppImagesRepository.instance.uploadInsuranceImage(
            requestId: requestId,
            file: file,
          );
        }
      }
      final file = controller.vehicleVideoFile.value;
      if (file != null && await file.exists()) {
        await AppImagesRepository.instance.uploadInsuranceImage(
          requestId: requestId,
          file: file,
        );
      }

      // ✅ reset loading after success
      buttonLoading.value = false;
    } catch (e) {
      buttonLoading.value = false;
      THelperFunctions.handleException(e);
    }
  }

  @override
  void onReady() {
    Get.put(InsuranceRepository());
    Get.put(AppImagesRepository());
    _loadDropDownMenusData();
    int? savedIndex = TLocalStorage().readData("PAGE_INDEX");
    if (savedIndex != null && savedIndex >= 0 && savedIndex <= 3) {
      currentPageIndex.value = savedIndex;
      pageController.jumpToPage(savedIndex);
    }
    super.onReady();
  }

  Future<void> _loadDropDownMenusData() async {
    try {
      final DropDownMenusRepository dropDownMenusRepository = Get.put(
        DropDownMenusRepository(),
      );

      final dropDownMenus = await dropDownMenusRepository
          .fetchAllDropDownMenus();

      if (dropDownMenus.isNotEmpty) {
        allDropDownModels.value = dropDownMenus;
      }
    } catch (e) {
      debugPrint("❌ Failed to load Menus data in from Local DB: $e");
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
