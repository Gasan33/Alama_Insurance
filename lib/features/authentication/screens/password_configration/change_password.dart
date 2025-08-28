import 'package:alama/data/services/exporter.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../common/widgets/buttons/primary_button.dart';
import '../../../../common/widgets/login_sing_up_widgets/login_signup_header.dart';
import '../../../../utils/validators/validation.dart';
import '../../controllers/forget_password/forget_password_controller.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.token, });

  final String token;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());
    return Scaffold(
      extendBody: true,

      body:  SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                const SizedBox(
                  height: TSizes.spaceBtwSections * 2,
                ),

                /// header logo and titles
                LoginSignUpHeader(
                    title: TTexts.resetYourPasswordTitle.tr,
                    ),

                Text(
                  TTexts.resetYourPasswordSubTitle.tr,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(
                  height: TSizes.spaceBtwSections,
                ),
                Form(
                  key: controller.changePasswordFormKey,
                  child: Column(
                    children: [
                      /// Password
                      Obx(
                        () => TextFormField(
                          controller: controller.newPasswordController,
                          obscureText: controller.hideNewPassword.value,
                          decoration: InputDecoration(
                            labelText: TTexts.password.tr,
                            suffixIcon: IconButton(
                              onPressed: () => controller.hideNewPassword
                                  .value = !controller.hideNewPassword.value,
                              icon: Icon(controller.hideNewPassword.value
                                  ? Iconsax.eye_slash
                                  : Iconsax.eye),
                            ),
                          ),
                          validator: (value) =>
                              TValidator.validatePassword(value!),
                        ),
                      ),
                      const SizedBox(
                        height: TSizes.spaceBtwInputField,
                      ),

                      /// confirm Password
                      Obx(
                        () => TextFormField(
                          controller: controller.confirmPasswordController,
                          obscureText: controller.hideConfirmPassword.value,
                          decoration: InputDecoration(
                            labelText: TTexts.rePassword.tr,
                            suffixIcon: IconButton(
                              onPressed: () =>
                                  controller.hideConfirmPassword.value =
                                      !controller.hideConfirmPassword.value,
                              icon: Icon(controller.hideConfirmPassword.value
                                  ? Iconsax.eye_slash
                                  : Iconsax.eye),
                            ),
                          ),
                          validator: (value) => TValidator.passwordMatch(
                              value, controller.newPasswordController.text),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: TSizes.spaceBtwItems,
                ),

                /// Buttons
                PrimaryButton(
                  loading: controller.buttonLoading,
                  title: TTexts.resetPassword.tr,
                  buttonBackgroundColor: TColors.primary,
                  // onPressed: ()=>Get.to(()=>SuccessPasswordChangeScreen()),
                  onPressed: () => controller.resetPassword(token: token,newPassword: controller.confirmPasswordController.text.trim()),
                ),
              ],
            ),
          ),
        ),

    );
  }
}
