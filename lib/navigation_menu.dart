import 'package:alama/features/claims/screen/claims.dart';
import 'package:alama/features/home/screens/home.dart';
import 'package:alama/features/my_policies/screen/my_policies.dart';
import 'package:alama/utils/local_storage/user_local_db.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax/iconsax.dart';
import 'data/services/exporter.dart';
import 'features/authentication/models/user/user_model.dart';
import 'features/drawer/screen/app_drawer.dart';
import 'features/notifications/screens/notification/notification.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({Key? key1}) : super(key: key1);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    // final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: MainScreensAppBar(drawerContext: context),
      drawer: Obx(()=>controller.isLoading.value?SizedBox.shrink(): AppDrawer(userModel: controller.user)),
      body: Obx(() => controller.screens[controller.currentPageIndex.value]),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [TShadowStyle.containerShadow],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: Obx(
              ()=> GNav(
                rippleColor: Colors.grey[300]!,
                hoverColor: Colors.grey[100]!,
                gap: 8,
                activeColor: Colors.black,
                iconSize: 24,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                duration: Duration(milliseconds: 400),
                tabBackgroundColor: Colors.grey[100]!,
                color: Colors.black,
                tabs: [
                  GButton(
                    icon: Iconsax.home,
                    text: TTexts.homeLabel.tr,
                    backgroundColor: TColors.secondary,
                    iconColor: TColors.grey,
                    iconActiveColor: TColors.primary,
                    textColor: TColors.primary,
                  ),
                  GButton(
                    icon: HugeIcons.strokeRoundedCar05,
                    text: TTexts.myPoliciesTitle.tr,
                    backgroundColor: TColors.secondary,
                    iconColor: TColors.grey,
                    iconActiveColor: TColors.primary,
                    textColor: TColors.primary,
                  ),
                  GButton(
                    icon: HugeIcons.strokeRoundedDashboardSquareAdd,
                    text: TTexts.claimsTitle.tr,
                    backgroundColor: TColors.secondary,
                    iconColor: TColors.grey,
                    iconActiveColor: TColors.primary,
                    textColor: TColors.primary,
                  ),
                  GButton(
                    icon: Iconsax.notification,
                    text: TTexts.notificationsTitle.tr,
                    backgroundColor: TColors.secondary,
                    iconColor: TColors.grey,
                    iconActiveColor: TColors.primary,
                    textColor: TColors.primary,
                    textStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: TColors.primary,
                    ),
                  ),
                ],
                selectedIndex: controller.currentPageIndex.value,
                onTabChange: (index) {
                  controller.currentPageIndex.value = index;
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  static NavigationController get instance => Get.find();
  final Rx<int> currentPageIndex = 0.obs;
  final RxBool isLoading = false.obs;
  final List<Widget> screens = <Widget>[
    Home(),
    MyPolicies(),
    Claims(),
    NotificationScreen(),
  ];
  final Rx<UserModel> _user = UserModel.empty().obs;
  UserModel get user => _user.value;

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  Future<void> _loadUser() async {
    isLoading.value = true;
    final storedUser = await UserLocalDB().getUserFromLocal();
    if (storedUser != null) {
      _user.value = storedUser;
    }
    isLoading.value = false;
  }
}

