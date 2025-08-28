import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../utils/constants/api_constants.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../../utils/http/http_client.dart';
import '../../../utils/local_storage/drop_down_menus_local_db.dart';
import '../../../utils/local_storage/storage_utility.dart';
import 'drop_down_models.dart';

/// Repository class for user-related operations
class DropDownMenusRepository extends GetxController {
  static DropDownMenusRepository get instance => Get.find();

  final Map<String, String> _defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${TLocalStorage().readData("TOKEN")}',
  };

  /// Function to fetch user details based on user ID.
  // Future<Map<String, dynamic>>
  Future<DropDownModels> fetchAllDropDownMenus() async {
    try {
      // Try to load menus from local storage
      final localDropDowns = await DropDownMenusLocalDb().getMenusFromLocal();
      if (localDropDowns != null) {
        debugPrint("✅ Loaded menus from local storage.");
        return localDropDowns;
      }

      // Otherwise fetch from API
      final response = await THttpHelper.get(
        ApiConstants.getDropDownMenusEndPoint,
        _defaultHeaders,
      );

      if (response['code'] == 200) {
        final fetchedDropDowns = DropDownModels.fromJson(response["data"]);
        await DropDownMenusLocalDb().saveMenuLocally(fetchedDropDowns);
        debugPrint("✅ Menus fetched from API & saved locally.");
        return fetchedDropDowns;
      } else {
        THelperFunctions.showError(response['message']);
        return DropDownModels.empty(); // fallback safe return
      }
    } catch (e) {
      THelperFunctions.handleException(e);
      return DropDownModels.empty(); // fallback safe return
    }
  }

}
