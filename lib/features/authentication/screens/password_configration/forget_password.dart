import 'package:alama/common/widgets/appbar/appbar.dart';
import 'package:alama/data/services/exporter.dart';
import '../../../../common/widgets/buttons/primary_button.dart';
import '../../../../common/widgets/login_sing_up_widgets/button_and_text.dart';
import '../../../../common/widgets/login_sing_up_widgets/login_signup_header.dart';
import '../../../../utils/validators/validation.dart';
import '../../controllers/forget_password/forget_password_controller.dart';
import '../login/login_screen.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());
    return Scaffold(
      //extendBody: true,
      appBar: TAppBar(),
      bottomNavigationBar: ButtonAndTextWidget(
        text1: TTexts.rememberPassword.tr,
        text2: TTexts.login.tr,
        onPressed: () => Get.offAll(() => const LoginScreen()),
      ),
      body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: TSizes.spaceBtwSections * 2,
                ),

                /// header logo and titles
                LoginSignUpHeader(
                    title: TTexts.forgetPasswordTitle.tr,
                    ),

                Text(
                  TTexts.forgetPasswordSubTitle.tr,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                const SizedBox(
                  height: TSizes.spaceBtwSections,
                ),

                /// Text Fields
                Form(
                  key: controller.forgetPasswordFormKey,
                  child: TextFormField(
                    controller: controller.email,
                    decoration: InputDecoration(
                      labelText: TTexts.loginEmailHint.tr,
                      //prefixIcon: Icon(Iconsax.direct_right),
                    ),
                    validator: (value) => TValidator.validateEmail(value),
                  ),
                ),
                const SizedBox(
                  height: TSizes.spaceBtwInputField,
                ),

                /// Submit Button
                PrimaryButton(
                  title: TTexts.sendCode.tr,
                  buttonBackgroundColor: TColors.primary,
                  loading: controller.buttonLoading,
                  // onPressed: ()=>Get.to(()=>ConfirmationCodeScreen(email: controller.email.text.trim(),)),
                  onPressed: () {
                    ForgetPasswordController.instance.start.value = 60;
                    ForgetPasswordController.instance.startTimer();
                    controller.forgetPassword( email: controller.email.text.trim(),);
                  },
                ),

                const SizedBox(
                  height: TSizes.spaceBtwSections,
                ),


              ],
            ),
          ),
        ),

    );
  }
}
