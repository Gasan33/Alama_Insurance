import 'package:hive/hive.dart';
import '../../features/authentication/models/user/user_model.dart';
import '../../features/insurance_plans/models/menu_response_model.dart';
import '../../features/insurance_plans/models/new_insurance_models/new_insurance_model.dart';
void registerHiveAdapters() async {
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(VehicleModelAdapter());
  Hive.registerAdapter(InsuranceModelAdapter());
  Hive.registerAdapter(PreviewAndEvaluationFormModelAdapter());
  Hive.registerAdapter(QuotePaymentFormModelAdapter());
  Hive.registerAdapter(NewInsuranceModelAdapter());
  Hive.registerAdapter(MenuResponseModelAdapter());
  Hive.registerAdapter(MenuDataAdapter());
  Hive.registerAdapter(IdTypeAdapter());
  Hive.registerAdapter(MoneySourceAdapter());
  Hive.registerAdapter(CarMarkAdapter());
  Hive.registerAdapter(InsuranceTypeAdapter());
  Hive.registerAdapter(PurposeOfUseAdapter());
}
