import 'package:alama/features/insurance_plans/models/menu_response_model.dart';
import 'package:hive/hive.dart';
import '../constants/enums.dart';

class DropDownMenuLocalData {
  DropDownMenuLocalData({required this.dropDownType});

  static const String _boxName = "menuBox";
  final  DropDownTypes dropDownType;
  


  Future<Box<MenuResponseModel>> init() async {
    if (!Hive.isBoxOpen(_boxName)) {
      return  await Hive.openBox<MenuResponseModel>(_boxName);
    } else {
      return Hive.box<MenuResponseModel>(_boxName);
    }
  }

  /// Save All User Data once
  Future<void> saveUserLocally(MenuResponseModel user) async {
    final Box<MenuResponseModel> menuBox = await init();
    await menuBox.put(dropDownType, user);
  }

  /// Save One Field
  Future<void> saveOneField(String fieldName, dynamic value) async {
    final Box<MenuResponseModel> menuBox = await init();

    // Get the current user
    final currentMenu = menuBox.get(dropDownType);
    if (currentMenu == null) return;

    // Convert to Map so we can update dynamically
    final menuMap = currentMenu.toJson();

    if (menuMap.containsKey(fieldName)) {
      menuMap[fieldName] = value;

      // Create updated MenuResponseModel from the map
      final updatedMenu = MenuResponseModel.fromJson(menuMap);

      // Save back to Hive
      await menuBox.put(dropDownType, updatedMenu);
    } else {
      throw ArgumentError("Field '$fieldName' does not exist in MenuResponseModel");
    }
  }


  /// Get All User Data
  Future<MenuResponseModel?> getUserFromLocal() async {
    final Box<MenuResponseModel> menuBox = await init();

    return menuBox.get(dropDownType);
  }

  /// Get One Field
  dynamic getField(String fieldName) async {
    final Box<MenuResponseModel> menuBox = await init();
    final user = menuBox.get(dropDownType); // Get MenuResponseModel
    if (user == null) return null;

    final userMap = user.toJson();
    return userMap[fieldName];
  }


  /// Delete User Data
  Future<void> deleteUserLocally() async {
    final Box<MenuResponseModel> menuBox = await init();

    await menuBox.delete(dropDownType);
  }

  /// Delete One Field
  Future<void> deleteField(int fieldIndex) async {
    final Box<MenuResponseModel> menuBox = await init();

    await menuBox.delete(dropDownType);
  }

  /// Clear the whole box
  Future<void> clearAll() async {
    final Box<MenuResponseModel> menuBox = await init();

    await menuBox.clear();
  }
}
