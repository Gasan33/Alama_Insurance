import 'package:alama/features/authentication/models/user/user_model.dart';
import 'package:alama/utils/local_storage/storage_utility.dart';

class UserLocalDB {
  final _storage = TLocalStorage();
  static const String _userKey = "USER";

  /// Get the stored user from local storage
  Future<UserModel?> getUserFromLocal() async {
    try {
      final data = await _storage.readData(_userKey);
      if (data == null) return null;

      return UserModel.fromJson(data);
    } catch (e) {
      // Handle corrupted data gracefully
      await clearAll();
      return null;
    }
  }

  /// Save the entire user model
  Future<void> saveUserLocally(UserModel user) async {
    await _storage.saveData(_userKey, user.toJson());
  }

  /// Update a single field in the user model
  Future<void> saveOneField(String fieldName, dynamic value) async {
    final user = await getUserFromLocal();
    if (user == null) return;

    // convert to map and update field
    final userMap = user.toJson();
    userMap[fieldName] = value;

    // save updated user
    await _storage.saveData(_userKey, userMap);
  }

  /// Update a single field in the user model
  Future<dynamic> getOneField(String fieldName) async {
    final user = await getUserFromLocal();
    if (user == null) return;

    // convert to map and update field
    final userMap = user.toJson();
    return userMap[fieldName];
  }

  /// Remove the user from local storage
  Future<void> clearAll() async {
    await _storage.removeData(_userKey);
  }
}
