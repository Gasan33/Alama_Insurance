import 'package:alama/data/services/exporter.dart';
import 'package:hugeicons/hugeicons.dart';
import '../images/circular_image.dart';

class MainScreensAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainScreensAppBar({super.key,  this.drawerContext});
  final BuildContext? drawerContext;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return AppBar(
      elevation: 0,
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      centerTitle: true,
      leading: Builder(
        builder: (drawerContext) => IconButton(
          onPressed:()=> Scaffold.of(drawerContext).openDrawer(),
          icon: Icon(
            HugeIcons.strokeRoundedMenu03,
            color: isDark ? TColors.darkIconColor : TColors.lightIconColor,
          ),
        ),
      ),
      // leading: GestureDetector(
      //   onTap: onPressed,
      //   child: Icon(
      //     HugeIcons.strokeRoundedMenu03,
      //     color: isDark ? TColors.darkIconColor : TColors.lightIconColor,
      //   ),
      // ),
      title: Image.asset(TImage.appLogo, height: 48),

      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: TSizes.defaultSpace),
          child: TCircularImage(image: TImage.profile, height: 32, width: 32),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(
          height: 1,
          margin:const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace) ,
          width: TDeviceUtils.getScreenWidth(context),
          color: TColors.softGrey,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    TDeviceUtils.getAppBarHeight() + 0.5, // add height for bottom border
  );
}
