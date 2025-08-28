import 'package:alama/common/widgets/images/dotted_border_circle_image.dart';
import 'package:alama/common/widgets/layouts/list_layout.dart';
import 'package:alama/features/authentication/models/user/user_model.dart';
import 'package:alama/features/drawer/screen/drawer_items/settings/settings_screen.dart';
import 'package:alama/utils/constants/icons_strings.dart';
import '../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import '../../../data/services/exporter.dart';
import '../../../utils/local_storage/storage_utility.dart';
import '../../../utils/popups/general_popups/log_out_popup.dart';
import 'drawer_items/faqs_screen.dart';
import 'drawer_items/profile/profile_screen.dart';
import 'drawer_items/support/support_and_feed_back_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.userModel});

  final UserModel userModel;

  Widget _buildLanguageButton(
    BuildContext context, {
    required String label,
    required Locale locale,
  }) {
    final isSelected = Get.locale == locale;

    return TRoundedContainer(
      width: 56,
      height: 40,
      radius: 8,
      backgroundColor: isSelected ? TColors.primary : TColors.grey,
      showBorder: false,
      onPressed: () {
        Get.updateLocale(locale);
        if (locale == arabic) {
          TLocalStorage().saveData('SELECTED_LANGUAGE', "AR");
        } else {
          TLocalStorage().saveData('SELECTED_LANGUAGE', "ENG");
        }
      },
      child: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: TColors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final drawerItems = [
      TTexts.profileTitle.tr,
      TTexts.changePasswordTitle.tr,
      TTexts.examinationCenterLocationsTitle.tr,
      TTexts.notificationsTitle.tr,
      TTexts.faqsTitle.tr,
      TTexts.supportTitle.tr,
      TTexts.settingsTitle.tr,
      TTexts.signOutTitle.tr,
    ];

    final drawerItemsIcons = [
      TIcons.profileIcon,
      TIcons.changePasswordIcon,
      TIcons.locationIcon,
      TIcons.notificationIcon,
      TIcons.faqsIcon,
      TIcons.supportIcon,
      TIcons.settingsIcon,
      TIcons.signOutIcon,
    ];
    final List<VoidCallback?> drawerOnTap = [
      () => Get.to(() => const ProfileScreen()),
      () {
        Navigator.pop(context);
      },
      () {
        Navigator.pop(context);
      },
      () {
        Navigator.pop(context);
      },
      () => Get.to(FAQsScreen()),
      () => Get.to(SupportAndFeedbackScreen()),
      () => Get.to(SettingsScreen()),

      () {
        showDialog(
          context: context,
          builder: (context) => const LogOutPopUpForm(),
        );
      },
    ];

    return Drawer(
      backgroundColor: TColors.light,
      child: Stack(
        children: [
          /// 🔹 Background Layer (Logo & Version)
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: TSizes.defaultSpace),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Opacity(
                      opacity: 0.1,
                      child: Image.asset(
                        TImage.appLogo,
                        width: 120,
                        height: 120,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      TTexts.copyRight.tr,
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(color: TColors.primary),
                    ),
                    Text(
                      "Version 1.0",
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(color: TColors.primary),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// 🔹 Foreground Layer (Scrollable Content)
          ListView(
            padding: EdgeInsets.zero,
            children: [
              Stack(
                children: [
                  TCurvedEdgeWidget(
                    child: Container(height: 200, color: TColors.primary),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        children: [
                          TDottedBorderCircleImage(
                            image: TImage.profile,
                            imageSize: 100,
                            status: false,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            userModel.fullName.toUpperCase(),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: TColors.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// 🔹 Language Switcher
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildLanguageButton(
                      context,
                      label: "ENG",
                      locale: english,
                    ),
                    const SizedBox(width: 12),
                    _buildLanguageButton(context, label: "AR", locale: arabic),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              /// 🔹 Drawer Menu Items
              ListLayout(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: drawerItems.length,
                itemBuilder: (_, index) => ListTile(
                  leading: SvgPicture.asset(
                    drawerItemsIcons[index],
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      TColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: Text(drawerItems[index]),
                  onTap: drawerOnTap[index],
                ),
              ),

              const SizedBox(height: 120), // Leave space for logo background
            ],
          ),
        ],
      ),
    );
  }
}
