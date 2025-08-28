import 'package:hive/hive.dart';
import '../../features/authentication/models/user/user_model.dart';

class UserLocalDB {

  static const String _boxName = "userBox";
  static const String _userKey = 'currentUser';


  Future<Box<UserModel>> init() async {
    if (!Hive.isBoxOpen(_boxName)) {
     return  await Hive.openBox<UserModel>(_boxName);
    } else {
      return Hive.box<UserModel>(_boxName);
    }
  }

  /// Save All User Data once
  Future<void> saveUserLocally(UserModel user) async {
    final Box<UserModel> userBox = await init();
    await userBox.put(_userKey, user);
  }

  /// Save One Field
  Future<void> saveOneField(String fieldName, dynamic value) async {
    final Box<UserModel> userBox = await init();

    // Get the current user
    final currentUser = userBox.get(_userKey);
    if (currentUser == null) return;

    // Convert to Map so we can update dynamically
    final userMap = currentUser.toJson();

    if (userMap.containsKey(fieldName)) {
      userMap[fieldName] = value;

      // Create updated UserModel from the map
      final updatedUser = UserModel.fromJson(userMap);

      // Save back to Hive
      await userBox.put(_userKey, updatedUser);
    } else {
      throw ArgumentError("Field '$fieldName' does not exist in UserModel");
    }
  }


  /// Get All User Data
  Future<UserModel?> getUserFromLocal() async {
    final Box<UserModel> userBox = await init();

    return userBox.get(_userKey);
  }

  /// Get One Field
  dynamic getField(String fieldName) async {
    final Box<UserModel> userBox = await init();
    final user = userBox.get(_userKey); // Get UserModel
    if (user == null) return null;

    final userMap = user.toJson();
    return userMap[fieldName];
  }


  /// Delete User Data
  Future<void> deleteUserLocally() async {
    final Box<UserModel> userBox = await init();

    await userBox.delete(_userKey);
  }

  /// Delete One Field
  Future<void> deleteField(int fieldIndex) async {
    final Box<UserModel> userBox = await init();

    await userBox.delete(_userKey[fieldIndex]);
  }

  /// Clear the whole box
  Future<void> clearAll() async {
    final Box<UserModel> userBox = await init();

    await userBox.clear();
  }
}
