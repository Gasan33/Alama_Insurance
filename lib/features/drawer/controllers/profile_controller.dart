import 'dart:io';

import '../../../data/services/exporter.dart';
import '../../../utils/local_storage/storage_utility.dart';
import '../../../utils/local_storage/user_local_db.dart';
import '../../authentication/models/user/user_model.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final RxBool isProfileImage = false.obs;
  final RxBool loading = false.obs;
  final Rx<File?> profileImage = File("").obs;

  final Rx<UserModel> _user = UserModel.empty().obs;
  UserModel get user => _user.value;

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  Future<void> _loadUser() async {
    loading.value=true;
    final storedUser = await UserLocalDB().getUserFromLocal();
    profileImage.value=File(TLocalStorage().readData("PROFILE_PIC"));
    print(profileImage.value);
    if (storedUser != null) {
      _user.value = storedUser;
    }
    loading.value=false;

  }
}