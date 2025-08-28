import 'package:alama/data/repositories/user/user_repository.dart';
import 'package:alama/features/authentication/models/user/user_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../../utils/local_storage/storage_utility.dart';
import '../../../utils/local_storage/user_local_db.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  /// Reactive user model (UI auto-updates when user changes)
  final Rx<UserModel> user = UserModel.empty().obs;

  final UserRepository userRepository = Get.put(UserRepository());

  @override
  void onInit() {
    super.onInit();
    _initializeUser();
  }

  Future<void> _initializeUser() async {
    await fetchUser();
  }

  Future<void> fetchUser() async {
    try {
      final localUser = await UserLocalDB().getUserFromLocal();

      if (localUser != null) {
        debugPrint("✅ Loaded user from local storage.");
        user.value = localUser;
        return;
      }

      // Fetch from API if not found locally
      final response = await userRepository.fetchUserDetails();
      if (response['code'] == 200) {
        final fetchedUser = UserModel.fromJson(response["data"]);
        user.value = fetchedUser;

        await UserLocalDB().saveUserLocally(fetchedUser);
        debugPrint("✅ User fetched from API & saved locally.");
      } else {
        THelperFunctions.showError(response['message']);
      }
    } catch (e) {
      THelperFunctions.handleException(e);
    }
  }

  /// Refresh user from API (ignores local cache)
  Future<void> refreshUser() async {
    try {
      final response = await userRepository.fetchUserDetails();
      if (response['code'] == 200) {
        final fetchedUser = UserModel.fromJson(response["data"]);
        user.value = fetchedUser;

        await UserLocalDB().saveUserLocally(fetchedUser);
        debugPrint("🔄 User refreshed from API.");
      } else {
        THelperFunctions.showError(response['message']);
      }
    } catch (e) {
      THelperFunctions.handleException(e);
    }
  }

  /// Clear user data (e.g., on logout)
  Future<void> logout() async {
    user.value = UserModel.empty();
    await UserLocalDB().clearAll();
    TLocalStorage().logout();
    debugPrint("🚪 User logged out & local data cleared.");
  }
}
