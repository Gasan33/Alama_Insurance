import 'dart:io';
import 'package:alama/data/services/exporter.dart'
    show PageController, Curves, TextEditingController, THelperFunctions;
import 'package:alama/features/authentication/models/user/user_model.dart';
import 'package:alama/features/insurance_plans/models/new_insurance_models/insurance_model.dart';
import 'package:alama/features/insurance_plans/models/new_insurance_models/vehicle_model.dart';
import 'package:alama/utils/local_storage/insurance_local_db.dart';
import 'package:alama/utils/local_storage/vehicle_info_local_db.dart';
import 'package:get/get.dart';
import '../../../../utils/local_storage/user_local_db.dart';

class QuoteAndPaymentFormController extends GetxController {
  static QuoteAndPaymentFormController get instance => Get.find();

  UserModel user = UserModel.empty();
  VehicleModel vehicleModel = VehicleModel.empty();
  InsuranceModel insuranceModel = InsuranceModel.empty();
  final billNumberController = TextEditingController();
  final pageController = PageController(keepPage: false);

  final Rx<int> selectCategoryOption = 0.obs;
  final Rx<int> selectOption = 0.obs;
  final Rx<int> currentPageIndex = 0.obs;

  final Rx<bool> showPaymentMethod = false.obs;
  final RxMap<String, double> insuranceDetails = <String, double>{}.obs;
  final RxInt isPaidIndex = (-1).obs;

  final RxBool isBillNumberFileImage = false.obs;
  final Rx<File?> billNumberImage = Rx<File?>(null);

  void updatePageIndicator(int index) => pageController.animateToPage(
    index,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutSine,
  );

  @override
  void onInit() {
    super.onInit();
    _initAsync();
  }

  Future<void> _initAsync() async {
    user = await UserLocalDB().getUserFromLocal() ?? UserModel.empty();
    vehicleModel = await VehicleInfoLocalDb().getVehicleInfoFromLocal() ?? VehicleModel.empty();
    insuranceModel = await InsuranceInfoLocalDb().getInsuranceInfoFromLocal() ?? InsuranceModel.empty();

    final amountString = vehicleModel.requestedInsuranceAmount;
    final amount = double.tryParse(amountString.toString()) ?? 0.0;

    insuranceDetails.value = THelperFunctions().calculateInsurance(amount);
  }


}
