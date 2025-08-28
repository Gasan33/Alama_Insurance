import 'package:alama/utils/constants/icons_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';

class LoginSignUpHeader extends StatelessWidget {
  const LoginSignUpHeader(
      {super.key, required this.title,  this.showLogo=true});

  final String title;
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Logo
         showLogo? Image.asset(
 TImage.appLogo,
            height: TDeviceUtils.getScreenHeight() * 0.08,
            width: TDeviceUtils.getScreenWidth(context) * 0.5,
          ):const SizedBox(),
           SizedBox(
            height:showLogo? TSizes.spaceBtwSections:0,
          ),

          /// title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineLarge!.apply(color: TColors.primary),
                ),
              ),

              SizedBox(
                width: TDeviceUtils.getScreenWidth(context) * 0.3,
                child: SvgPicture.asset(
                  TIcons.starShape,
                  height: TDeviceUtils.getScreenWidth(context) * 0.3,
                  width: TDeviceUtils.getScreenWidth(context) * 0.3,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
