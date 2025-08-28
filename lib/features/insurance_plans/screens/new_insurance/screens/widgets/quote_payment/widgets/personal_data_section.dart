import 'package:alama/common/widgets/layouts/list_layout.dart';
import 'package:alama/features/authentication/models/user/user_model.dart';
import 'package:alama/utils/local_storage/storage_utility.dart';

import '../../../../../../../../common/widgets/texts/horizontal_icon_text.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';

class PersonalDataSection extends StatelessWidget {
  const PersonalDataSection({super.key, required this.user});
  final UserModel user;
  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      TTexts.customerName.tr,
      TTexts.nationality.tr,
      TTexts.dobTitle.tr,
      TTexts.nationalIDNumber.tr,
      TTexts.documentType.tr,
      TTexts.residentialAddress.tr,
      TTexts.phone.tr,
      TTexts.email.tr,
    ];
    List<String> subTiles = [
      user.fullName,
      user.nationality,
      user.dateOfBirth,
      user.nationalId,
      "${TLocalStorage().readData("SELECTED_DOCUMENT_TYPE")} | ${user.nationalId} | ${user.issuePlace} | ${user.issueDate} | ${user.expiryDate}",
      "${user.city} | ${user.state} | ${user.area} | ${user.street} | ${user.buildingNumber}",
      user.phone,
      user.email,
    ];

    List<String> icons = [
      TIcons.profileIcon,
      TIcons.nationalityIcon,
      TIcons.calenderPermissionsIcon,
      TIcons.idIcon,
      TIcons.idIcon,
      TIcons.locationIcon,
      TIcons.phoneCallIcon,
      TIcons.mailIcon,
    ];

    return TRoundedContainer(
      showBorder: false,
      radius: TSizes.md,
      padding: EdgeInsetsDirectional.all(TSizes.md),
      child: ListLayout(
        itemCount: titles.length,
        separatorHeight: TSizes.md,
        itemBuilder: (_, index) => HorizontalIconText(
          icon: icons[index],
          subTitle: subTiles[index],
          title: titles[index],
          maxLine: 2,
          iconSize: 16,
          titleTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600,color: TColors.primary),
          subTitleTextStyle: Theme.of(context).textTheme.bodySmall,
        ),

      ),
    );
  }
}
