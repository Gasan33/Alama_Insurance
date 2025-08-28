import 'package:alama/common/widgets/text_fields/phone_input_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/buttons/primary_button.dart';
import '../../../../../common/widgets/login_sing_up_widgets/button_and_text.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/popups/general_popups/change_birth_date_popup.dart';
import '../../../../../utils/validators/validation.dart';
import '../../../controllers/signup/signup_controller.dart';
import '../../login/login_screen.dart';
import 'terms_and_conditions_check_box.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());
    return Form(
      key: controller.signupFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
        child: Column(
          children: [
            /// First & Last Name
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.firstNameController,
                    expands: false,
                    decoration: InputDecoration(labelText: TTexts.fName.tr),
                    validator: (value) =>
                        TValidator.validateEmptyText(TTexts.fName.tr, value!),
                  ),
                ),
                const SizedBox(width: TSizes.spaceBtwInputField),
                Expanded(
                  child: TextFormField(
                    controller: controller.lastNameController,
                    expands: false,
                    decoration: InputDecoration(labelText: TTexts.lName.tr),
                    validator: (value) =>
                        TValidator.validateEmptyText(TTexts.lName.tr, value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: TSizes.spaceBtwInputField),

            /// Email
            TextFormField(
              controller: controller.emailController,
              decoration: InputDecoration(labelText: TTexts.email.tr),
              validator: (value) => TValidator.validateEmail(value!),
            ),
            const SizedBox(height: TSizes.spaceBtwInputField),

            /// Phone
            PhoneInputField(
              controller: controller.phoneController,
              selectedCountryCode: controller.countryCode,
              // onChanged: (value) => _saveToStorage("KYC_PERSONAL_DATA_PHONE", controller.phoneEditingController),
              onCountryPicked: (picked) {
                debugPrint("Country picked: ${picked.dialCode}");
              },
            ),
            const SizedBox(height: TSizes.spaceBtwInputField),
            TextFormField(
              controller: controller.dateOfBirthController,
              decoration: InputDecoration(labelText: TTexts.dobTitle.tr),
              keyboardType: TextInputType.datetime,
              textInputAction: TextInputAction.next,
              readOnly: true,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => ChangeBirthDatePopUpForm(
                    controller: controller.dateOfBirthController,
                    onPressed: () => Get.back(),
                  ),
                );
              },
              validator: (value) =>
                  TValidator.validateEmptyText(TTexts.dobTitle.tr, value),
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
                validator: (value) => TValidator.validatePassword(value!),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwInputField),

            /// Re Type Password
            Obx(
              () => TextFormField(
                controller: controller.rePasswordController,
                obscureText: controller.hideRePassword.value,
                decoration: InputDecoration(
                  labelText: TTexts.rePassword.tr,
                  suffixIcon: IconButton(
                    onPressed: () => controller.hideRePassword.value =
                        !controller.hideRePassword.value,
                    icon: Icon(
                      controller.hideRePassword.value
                          ? Iconsax.eye_slash
                          : Iconsax.eye,
                      color: controller.hideRePassword.value
                          ? TColors.grey
                          : TColors.primary,
                    ),
                  ),
                ),
                validator: (value) => TValidator.passwordMatch(
                  value,
                  controller.passwordController.text,
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            /// TermConditions CheckBox
            TTermsAndConditionCheckBox(
              onTap: () => controller.privacyPolicy.value =
                  !controller.privacyPolicy.value,
              value: controller.privacyPolicy,
              onChanged: (value) => controller.privacyPolicy.value = value!,
            ),
            const SizedBox(height: TSizes.spaceBtwSections),

            /// SIng Up Button
            PrimaryButton(
              loading: false.obs,
              buttonBackgroundColor: TColors.primary,
              // onPressed: () => Get.to(() => SignUpConfirmationCode(email: "",id: "",)),
              onPressed: () => controller.signup(
                firstName: controller.firstNameController.text.trim(),
                lastName: controller.lastNameController.text.trim(),
                email: controller.emailController.text.trim(),
                confirmPassword: controller.rePasswordController.text.trim(),
                dateOfBirth: controller.dateOfBirthController.text.trim(),
                phone: controller.phoneController.text.trim(),
                nationality: "sudan",
              ),
              title: TTexts.register.tr.toUpperCase(),
            ),
            const SizedBox(height: TSizes.spaceBtwSections * 2),

            /// already have account
            ButtonAndTextWidget(
              isSignUp: true,
              text1: TTexts.alreadyHaveAccount.tr,
              text2: TTexts.login.tr,
              onPressed: () => Get.offAll(() => const LoginScreen()),
            ),
          ],
        ),
      ),
    );
  }
}
