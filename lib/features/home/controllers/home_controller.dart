import '../../../data/services/exporter.dart';
import '../../../utils/local_storage/user_local_db.dart';
import '../../authentication/models/user/user_model.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final Rx<UserModel> _user = UserModel.empty().obs;
  UserModel get user => _user.value;
  RxBool loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  Future<void> _loadUser() async {
    loading.value=true;
    final storedUser = await UserLocalDB().getUserFromLocal();
    if (storedUser != null) {
      _user.value = storedUser;
    }
    loading.value=false;
  }
}
