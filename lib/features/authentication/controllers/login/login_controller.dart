import 'package:alama/features/authentication/controllers/user_controller.dart';

import '../../../../data/repositories/authentication_repository/authentication_repository.dart';
import '../../../../data/services/exporter.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/local_storage/storage_utility.dart';
import '../../../../utils/popups/general_popups/full_screen_loader.dart';
import '../../../../utils/popups/general_popups/loaders.dart';
import '../../screens/login/login_screen.dart';
import '../../screens/permissions/permissions.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  // Observables
  final rememberMe = false.obs;
  final hidePassword = true.obs;

  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final storage = TLocalStorage();
  final loginFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    _loadRememberedCredentials();
    _checkFirstTimePermissions();
    super.onInit();
  }

  void _loadRememberedCredentials() {
    emailController.text = storage.readData('REMEMBER_ME_EMAIL') ?? "";
    passwordController.text = storage.readData('REMEMBER_ME_PASSWORD') ?? "";
  }

  void _checkFirstTimePermissions() {
    if (storage.readData("isPermissionsFirstTime") == null) {
      storage.saveData("isPermissionsFirstTime", true);
    }

    if (storage.readData("isPermissionsFirstTime") == true) {
      Future.delayed(Duration.zero, () {
        showDialog(
          context: Get.context!,
          builder: (context) => const PermissionsScreen(),
        );
      });
    }
  }

  /// -- Email & Password SignIn
  Future<void> emailAndPasswordSignIn({
    required String email,
    required String password,
  }) async {
    try {
      _startLoader();

      if (!await _isConnected()) return;
      if (!loginFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (rememberMe.value) {
        _rememberCredentials(email, password);
      }

      final response = await AuthenticationRepository.instance
          .loginWithEmailAndPassword(email: email, password: password);

      _handleLoginResponse(response);
    } catch (e) {
      _handleError(e);
    }
  }

  /// -- Google SignIn
  // Future<void> googleSignIn() async {
  //   try {
  //     if (!await _isConnected()) return;
  //
  //     final credential = await AuthenticationRepository.instance.signInWithGoogle();
  //     if (credential.user == null) {
  //       _showError("Google sign-in failed.");
  //       return;
  //     }
  //
  //     _startLoader();
  //
  //     final user = credential.user!;
  //     if (rememberMe.value) {
  //       _rememberCredentials(user.email, user.uid);
  //     }
  //
  //     final emailCheck = await AuthenticationRepository.instance.googleEmailCheck(user.email!);
  //
  //     if (emailCheck['message'] == 'Email already exist.') {
  //       await _handleGoogleLogin(user.email!, user.uid);
  //     } else if (emailCheck['code'] == 312) {
  //       _showError("Google Sign-In failed. Email not allowed.");
  //     } else {
  //       await _handleGoogleRegistration(user);
  //     }
  //   } catch (e) {
  //     _handleError(e);
  //   }
  // }

  // Future<void> _handleGoogleLogin(String email, String password) async {
  //   final loginResponse = await AuthenticationRepository.instance.loginWithEmailAndPassword(email, password);
  //   _handleLoginResponse(loginResponse);
  // }
  //
  // Future<void> _handleGoogleRegistration(User user) async {
  //   final registerResponse = await AuthenticationRepository.instance.registerWithEmailAndPassword(
  //     user.displayName?.split(" ").first ?? '',
  //     user.displayName?.split(" ").last ?? '',
  //     user.email ?? '',
  //     user.uid,
  //     user.uid,
  //     '',
  //   );
  //
  //   if (registerResponse["code"] == 200) {
  //     await _handleGoogleLogin(user.email!, user.uid);
  //   } else {
  //     _showError(registerResponse["message"]);
  //   }
  // }

  /// -- Logout
  Future<void> logout() async {
    try {
      _startLoader();

      if (!await _isConnected()) return;

      if (rememberMe.value) {
        storage.removeData('REMEMBER_ME_EMAIL');
        storage.removeData('REMEMBER_ME_PASSWORD');
      }

      final response = await AuthenticationRepository.instance.logout();
      TFullScreenLoader.stopLoading();

      if (response['code'] == 200) {
        Get.offAll(() => const LoginScreen());
        TLoaders.successSnackBar(
          title: 'Success',
          message: response["body"]['message'].toString(),
        );
      } else {
        _showError(response['message']);
      }
    } catch (e) {
      _handleError(e);
    }
  }

  /// -- Utilities

  void _rememberCredentials(String? email, String? password) {
    if (email != null) storage.saveData('REMEMBER_ME_EMAIL', email);
    if (password != null) storage.saveData('REMEMBER_ME_PASSWORD', password);
  }

  void _startLoader() {
    TFullScreenLoader.openLoadingDialog('', TImage.loader);
  }

  Future<bool> _isConnected() async {
    final connected = await NetworkManager.instance.isConnected();
    if (!connected) {
      TFullScreenLoader.stopLoading();
      TLoaders.warningSnackBar(
        title: 'No Connection',
        message: 'Please check your internet.',
      );
      return false;
    }
    return true;
  }

  void _handleLoginResponse(Map<String, dynamic> response) async {
    TFullScreenLoader.stopLoading();

    if (response['code'] == 200) {
      debugPrint("############## response :\n$response");
      final token = response["data"]['token'];
      storage.saveData('TOKEN', token);
      Get.put(UserController());
      await UserController.instance.fetchUser();
      Get.offAll(() => const NavigationMenu());
      // TLoaders.successSnackBar(title: 'Welcome!', message: response['message'].toString());
    } else {
      _showError(response['message']);
    }
  }

  void _handleError(dynamic e) {
    TFullScreenLoader.stopLoading();
    TLoaders.errorSnackBar(title: TTexts.errorTitle.tr, message: e.toString());
  }

  void _showError(String message) {
    THelperFunctions.showAlert(TTexts.errorTitle.tr, message);
  }
}
