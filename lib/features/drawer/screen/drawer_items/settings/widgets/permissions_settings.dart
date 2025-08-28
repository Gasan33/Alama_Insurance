


import '../../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../data/services/exporter.dart';
import '../../../../../../utils/constants/icons_strings.dart';
import '../../../../controllers/settings_controller.dart';
import '../../../profile_feature_item.dart';

class PermissionsSettingsScreen extends StatelessWidget {
  const PermissionsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> title = [
      TTexts.locationsLabel.tr,
      TTexts.cameraTitle.tr,
      TTexts.contactsTitle.tr,
      TTexts.storageTitle.tr,
      TTexts.microphoneTitle.tr,
      TTexts.notificationsTitle.tr,
      TTexts.calendarTitle.tr,
    ];
    List<String> subTitle = [
      TTexts.locationPermissionTitle.tr,
      TTexts.cameraPermissionSubTitle.tr,
      TTexts.contactPermissionSubTitle.tr,
      TTexts.storagePermissionSubTitle.tr,
      TTexts.micPermissionSubTitle.tr,
      TTexts.notificationsPermissionSubTitle.tr,
      TTexts.calendarPermissionSubTitle.tr,
    ];
    List<String> icons = [
      TIcons.locationPermissionsIcon,
      TIcons.cameraPermissionsIcon,
      TIcons.contactsPermissionsIcon,
      TIcons.storagePermissionsIcon,
      TIcons.micPermissionsIcon,
      TIcons.notificationIcon,
      TIcons.settingsIcon,
    ];



    return Scaffold(
      appBar: TAppBar(
        title: Text(TTexts.permissionsTitle.tr),
      ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(
                    height: TSizes.sm,
                  ),

                  Text(
                    TTexts.permissionSubTitle.tr,
                    style: Theme.of(context).textTheme.labelMedium!.apply(
                        color: Get.isDarkMode
                            ? TColors.darkFontColor
                            : TColors.darkerGrey),
                  ),

                  ListLayout(
                      itemBuilder: (_, index) => ProfileFeaturesItemList(
                        icon: icons[index],
                        title: title[index],
                        showEditButton: false,
                        showSwitchButton: true,
                        permission: SettingsController.instance.permissionKey[index],
                        switchButtonValue: SettingsController.instance.permissionValue[index].obs,
                        isVerified: false,
                        subTitle: subTitle[index],
                      ),
                      itemCount: title.length),
                ],
              ),
            ),
          ),
        );
  }
}
