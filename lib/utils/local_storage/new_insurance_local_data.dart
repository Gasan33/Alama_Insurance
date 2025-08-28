import 'package:hive/hive.dart';
import '../../features/insurance_plans/models/new_insurance_models/new_insurance_model.dart';

class NewInsuranceLocalDB {

  /// New Insurance Box
  final _newInsuranceBox = Hive.box<NewInsuranceModel>('newInsuranceBox');

  /// Save All Insurance Data once
  Future<void> saveNewInsuranceLocally(NewInsuranceModel newInsurance) async {
    await _newInsuranceBox.put('currentNewInsurance', newInsurance);
  }

  /// Save One Field
  Future<void> saveField(String fieldName, dynamic value) async {
    await _newInsuranceBox.put(fieldName, value);
  }

  /// Get One Field
  dynamic getField(String fieldName) {
    return _newInsuranceBox.get(fieldName);
  }

  /// Get All Insurance Data
  NewInsuranceModel? getNewInsuranceFromLocal() {
    return _newInsuranceBox.get('currentNewInsurance');
  }

  /// Delete All Insurance Data
  Future<void> deleteNewInsuranceLocally() async {
    await _newInsuranceBox.delete('currentNewInsurance');
  }

  /// Delete One Field
  Future<void> deleteField(String fieldName) async {
    await _newInsuranceBox.delete(fieldName);
  }
}
