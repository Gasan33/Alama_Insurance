import 'package:alama/utils/constants/icons_strings.dart';
import 'package:alama/utils/popups/general_popups/log_out_popup.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../utils/popups/profile_popups/about_app_popup.dart';
import '../../../controllers/profile_controller.dart';
import '../support/support_and_feed_back_screen.dart';
import 'widgets/profile_item.dart';
import 'widgets/profile_pic.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: TAppBar(title: Text(TTexts.profileTitle.tr)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: TSizes.defaultSpace * 2),
              Center(child: ProfilePic()),
              SizedBox(height: TSizes.spaceBtwSections),
              Center(
                child: Obx(
                  () => controller.loading.value
                      ? SizedBox.shrink()
                      : Text(
                          controller.user.fullName.toUpperCase(),
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                ),
              ),
              SizedBox(height: TSizes.sm),
              Center(
                child: Obx(
                  () => controller.loading.value
                      ? SizedBox.shrink()
                      : Text(
                          controller.user.email,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                ),
              ),
              SizedBox(height: TSizes.defaultSpace * 2),
              ProfileItem(
                title: TTexts.myAccountTitle.tr,
                subTitle: TTexts.myAccountSubtitle.tr,
                icon: TIcons.profileIcon2,
              ),
              SizedBox(height: TSizes.md),
              ProfileItem(
                title: TTexts.changePasswordTitle.tr,
                subTitle: TTexts.changePasswordSubtitle.tr,
                icon: TIcons.lockIcon2,
              ),
              SizedBox(height: TSizes.md),
              ProfileItem(
                title: TTexts.twoFactorTitle.tr,
                subTitle: TTexts.twoFactorSubtitle.tr,
                icon: TIcons.shieldIcon,
              ),
              SizedBox(height: TSizes.md),
              ProfileItem(
                title: TTexts.signOutLabel.tr,
                subTitle: TTexts.signOutSubtitle.tr,
                icon: TIcons.signOutIcon,
                onTap: () => Get.dialog(const LogOutPopUpForm()),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(TSizes.defaultSpace),
                child: Text(
                  TTexts.moreTitle.tr,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              ProfileItem(
                title: TTexts.helpSupportTitle.tr,
                icon: TIcons.supportIcon,
                onTap: () => Get.to(() => const SupportAndFeedbackScreen()),
              ),
              SizedBox(height: TSizes.md),
              ProfileItem(
                title: TTexts.aboutAppTitle.tr,
                icon: TIcons.infoIcon,
                onTap: () => Get.dialog(const AboutAppPopup()),
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
