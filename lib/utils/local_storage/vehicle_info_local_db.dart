import 'package:alama/utils/local_storage/storage_utility.dart';
import '../../data/services/exporter.dart';
import '../../features/insurance_plans/models/new_insurance_models/vehicle_model.dart';

class VehicleInfoLocalDb {
  final _storage = TLocalStorage();
  static const String _vehicleInfoKey = "VEHICLE_NEW_INSURANCE_INFO";

  /// Get the stored vehicle info from local storage
  Future<VehicleModel?> getVehicleInfoFromLocal() async {
    try {
      final data = await _storage.readData(_vehicleInfoKey);
      if (data == null) return null;

      return VehicleModel.fromJson(data);
    } catch (e) {
      // Handle corrupted data gracefully
      await clearAll();
      return null;
    }
  }

  /// Save the entire vehicle info model
  Future<void> saveVehicleInfoLocally(VehicleModel vehicleInfo) async {
    await _storage.saveData(_vehicleInfoKey, vehicleInfo.toJson());
  }

  /// Update a single field in the vehicle info model
  Future<void> saveOneField(String fieldName, dynamic value) async {
    // Get existing data (may be null if nothing saved yet)
    final currentData = await getVehicleInfoFromLocal();
    VehicleModel vehicleModel = currentData ?? VehicleModel.empty();

    // Convert to map
    final vehicleInfoMap = vehicleModel.toJson();

    // Update just that field
    if (vehicleInfoMap.containsKey(fieldName)) {
      vehicleInfoMap[fieldName] = value;
    } else {
      // Optional: prevent typos by logging a warning
      debugPrint("⚠️ Field '$fieldName' does not exist in VehicleModel");
    }

    // Save updated model back
    await _storage.saveData(_vehicleInfoKey, vehicleInfoMap);
  }



  /// Remove the vehicle info from local storage
  Future<void> clearAll() async {
    await _storage.removeData(_vehicleInfoKey);
  }
}
