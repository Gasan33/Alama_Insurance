import 'package:alama/features/authentication/controllers/user_controller.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../data/services/exporter.dart';
import '../../../features/authentication/screens/login/login_screen.dart';
import 'primary_popup_container.dart';

class LogOutPopUpForm extends StatelessWidget {
  const LogOutPopUpForm({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final loading=false.obs;
    return PrimaryPopupContainer(
      headIcon: TIcons.signOutIcon,
      title: TTexts.signOutLabel.tr,
      subTitle: TTexts.areYouSureYouWantToLogout.tr,
      loading: loading,
      buttonText: TTexts.signOutLabel.tr,
      onPressed: () async {
        loading.value=true;
       await Get.put(UserController()).logout();
        loading.value=false;
        Get.offAll(() => const LoginScreen());
      },
    );
  }
}
