import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/repositories/drop_down_menus_repository/drop_down_menus_repository.dart';
import '../models/menu_response_model.dart';

class DropDownMenusController extends GetxController{
  static DropDownMenusController get instance => Get.find();

  final dropDownMenusController = Get.put(DropDownMenusRepository());
  late final MenuResponseModel menuResponseModel;
  @override
  void onInit() {
    super.onInit();
    _loadDropDownMenusData();
  }
  Future<void> _loadDropDownMenusData() async {
    try {
      final response = await dropDownMenusController.fetchAllDropDownMenus();

      if (response["code"] == 200) {
        menuResponseModel = MenuResponseModel.fromJson(response["data"]);
        debugPrint(menuResponseModel.toString());

        update();
      }
    } catch (e) {
      debugPrint("❌ Failed to load user data in KycFormController: $e");
    }
  }

}