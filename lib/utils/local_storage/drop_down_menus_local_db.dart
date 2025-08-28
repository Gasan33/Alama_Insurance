import 'package:alama/data/repositories/drop_down_menus_repository/drop_down_models.dart';
import 'package:alama/utils/local_storage/storage_utility.dart';

class DropDownMenusLocalDb {
  final _storage = TLocalStorage();
  static const String _menuKey = "DROP_DOWN_MENUS";

  /// Get the stored menu from local storage
  Future<DropDownModels?> getMenusFromLocal() async {
    try {
      final data = await _storage.readData(_menuKey);
      if (data == null) return null;

      return DropDownModels.fromJson(data);
    } catch (e) {
      // Handle corrupted data gracefully
      await clearAll();
      return null;
    }
  }

  /// Save the entire menu model
  Future<void> saveMenuLocally(DropDownModels menu) async {
    await _storage.saveData(_menuKey, menu.toJson());
  }

  /// Update a single field in the menu model
  Future<void> saveOneField(String fieldName, dynamic value) async {
    final menu = await getMenusFromLocal();
    if (menu == null) return;

    // convert to map and update field
    final menuMap = menu.toJson();
    menuMap[fieldName] = value;

    // save updated menu
    await _storage.saveData(_menuKey, menuMap);
  }

  /// Update a single field in the menu model
  Future<dynamic> getOneField(String fieldName) async {
    final menu = await getMenusFromLocal();
    if (menu == null) return;

    // convert to map and update field
    final menuMap = menu.toJson();
    return menuMap[fieldName];
  }

  /// Remove the menu from local storage
  Future<void> clearAll() async {
    await _storage.removeData(_menuKey);
  }
}
