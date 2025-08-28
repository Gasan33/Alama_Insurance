import 'package:alama/common/widgets/appbar/appbar.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import 'package:alama/utils/popups/profile_popups/about_app_popup.dart';
import 'package:alama/utils/popups/profile_popups/change_theme_popup.dart';

import '../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../data/services/exporter.dart';
import '../../../../../utils/local_storage/storage_utility.dart';
import '../../../../../utils/popups/profile_popups/change_language_popup.dart';
import '../../../../../utils/popups/profile_popups/delete_account_popup.dart';
import '../../../controllers/settings_controller.dart';
import '../../profile_feature_item.dart';
import 'widgets/permissions_settings.dart';
import 'widgets/update_information_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SettingsController());
    final token = TLocalStorage().readData('TOKEN');
    List<String> title = [
      TTexts.languageTitle.tr,
      TTexts.themeTitle.tr,
      TTexts.updateInformationTitle.tr,
      TTexts.aboutAppTitle.tr,
      TTexts.permissionsTitle.tr,
      TTexts.deleteAccountTitle.tr,
    ];
    List<String> subTitle = [
      TTexts.languageSubTitle.tr,
      TTexts.themeSubTitle.tr,
      TTexts.updateInformationSubTitle.tr,
      TTexts.aboutAppTitle.tr,
      TTexts.permissionsSubTitle.tr,
      TTexts.deleteAccountSubTitle.tr,
    ];
    List<String> icons = [
      TIcons.languageIcon,
      TIcons.themeIcon,
      TIcons.editIcon,
      TIcons.infoIcon,
      TIcons.lockIcon,
      TIcons.clearIcon,
    ];
    List<Widget> route = [
      const ChangeLanguagePopUp(),
      const ChangeThemePopUp(),
      const UpdateInformationScreen(),
      const AboutAppPopup(),
      const PermissionsSettingsScreen(),
      const DeleteAccountPopUp(),
    ];
    return Scaffold(
      appBar: TAppBar(title: Text(TTexts.settingsLabel.tr)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: TSizes.sm),
              Text(
                TTexts.manageYourSettingsLabel.tr,
                style: Theme.of(context).textTheme.labelMedium!.apply(
                  color: Get.isDarkMode
                      ? TColors.darkFontColor
                      : TColors.darkerGrey,
                ),
              ),

              ListLayout(
                itemBuilder: (_, index) => GestureDetector(
                  onTap: () => index == 2 || index == 5
                      ? Get.to(route[index])
                      : showDialog(
                          context: context,
                          builder: (context) {
                            return route[index];
                          },
                        ),
                  child: ProfileFeaturesItemList(
                    icon: icons[index],
                    title: title[index],
                    isVerified: false,
                    showEditButton: false,
                    subTitle: subTitle[index],
                  ),
                ),
                itemCount: token != null ? title.length : title.length - 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
