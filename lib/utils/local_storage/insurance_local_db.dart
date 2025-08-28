import 'package:alama/utils/local_storage/storage_utility.dart';
import '../../data/services/exporter.dart';
import '../../features/insurance_plans/models/new_insurance_models/insurance_model.dart';

class InsuranceInfoLocalDb {
  final _storage = TLocalStorage();
  static const String _insuranceKey = "NEW_INSURANCE_INSURANCE_INFO";

  /// Get the stored Insurance info from local storage
  Future<InsuranceModel?> getInsuranceInfoFromLocal() async {
    try {
      final data = await _storage.readData(_insuranceKey);
      if (data == null) return null;

      return InsuranceModel.fromJson(data);
    } catch (e) {
      // Handle corrupted data gracefully
      await clearAll();
      return null;
    }
  }

  /// Save the entire Insurance info model
  Future<void> saveInsuranceInfoLocally(InsuranceModel insuranceInfo) async {
    await _storage.saveData(_insuranceKey, insuranceInfo.toJson());
  }

  /// Update a single field in the Insurance info model
  Future<void> saveOneField(String fieldName, dynamic value) async {
    // Get existing data (may be null if nothing saved yet)
    final currentData = await getInsuranceInfoFromLocal();
    InsuranceModel insuranceModel = currentData ?? InsuranceModel.empty();

    // Convert to map
    final insuranceInfoMap = insuranceModel.toJson();

    // Update just that field
    if (insuranceInfoMap.containsKey(fieldName)) {
      insuranceInfoMap[fieldName] = value;
    } else {
      // Optional: prevent typos by logging a warning
      debugPrint("⚠️ Field '$fieldName' does not exist in InsuranceModel");
    }

    // Save updated model back
    await _storage.saveData(_insuranceKey, insuranceInfoMap);
  }



  /// Remove the Insurance info from local storage
  Future<void> clearAll() async {
    await _storage.removeData(_insuranceKey);
  }
}
