import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../common/widgets/login_sing_up_widgets/button_and_text.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../utils/validators/validation.dart';
import '../../../controllers/login/login_controller.dart';
import '../../password_configration/forget_password.dart';
import '../../signup/signup_screen.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({super.key, this.isPopup = false});

  final bool isPopup;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Email
            TextFormField(
              controller: controller.emailController,
              decoration: InputDecoration(labelText: TTexts.loginEmailHint.tr),
              validator: (value) => TValidator.validateEmail(value),
            ),
            const SizedBox(height: TSizes.spaceBtwInputField),

            /// Password
            Obx(
              () => TextFormField(
                controller: controller.passwordController,
                obscureText: controller.hidePassword.value,
                decoration: InputDecoration(
                  labelText: TTexts.password.tr,
                  suffixIcon: IconButton(
                    onPressed: () => controller.hidePassword.value =
                        !controller.hidePassword.value,
                    icon: Icon(
                      controller.hidePassword.value
                          ? Iconsax.eye_slash
                          : Iconsax.eye,
                      color: controller.hidePassword.value
                          ? TColors.grey
                          : TColors.primary,
                    ),
                  ),
                ),
                validator: (value) =>
                    TValidator.validateEmptyText(TTexts.password.tr, value!),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwInputField / 2),

            /// Remember Me & Forget Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Remember Me
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Obx(
                      () => SizedBox(
                        height: TSizes.md,
                        width: TSizes.md,
                        child: Checkbox(
                          side: BorderSide(width: 0.5),
                          shape: CircleBorder(),
                          value: controller.rememberMe.value,
                          onChanged: (value) => controller.rememberMe.value =
                              !controller.rememberMe.value,
                        ),
                      ),
                    ),
                    const SizedBox(width: TSizes.sm),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Obx(
                            () =>  Text(
                          TTexts.rememberMe.tr,
                          style: const TextStyle().copyWith(
                              fontSize: 10.0,
                              fontWeight: FontWeight.w600,
                              color:controller.rememberMe.value==true? TColors.primary:TColors.grey),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),

                /// Forget Password
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () => Get.to(() => const ForgetPassword()),
                  child: Text(
                    TTexts.forgetPassword.tr,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle().copyWith(
                        fontSize: 10.0,
                        fontWeight: FontWeight.w600,
                        color:TColors.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: TSizes.spaceBtwItems),

            /// Sign In Button
            PrimaryButton(
              loading: false.obs,
              buttonBackgroundColor: TColors.primary,
              title: TTexts.login.tr.toUpperCase(),
              // onPressed: ()=>Get.offAll(()=>NavigationMenu()),
              onPressed: () => controller.emailAndPasswordSignIn(
              email:   controller.emailController.text.trim(),
               password:  controller.passwordController.text.trim(),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections*2),
            /// Don't Have Account
            ButtonAndTextWidget(
              text1: TTexts.notHaveAccount.tr,
              text2: TTexts.signup.tr,
              onPressed: () => Get.offAll(() => const SignUpScreen()),
            ),

          ],
        ),
      ),
    );
  }
}
