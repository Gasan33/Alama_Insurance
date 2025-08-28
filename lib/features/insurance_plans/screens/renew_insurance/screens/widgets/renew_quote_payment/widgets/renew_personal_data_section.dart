import 'package:alama/common/widgets/layouts/list_layout.dart';
import 'package:alama/utils/local_storage/storage_utility.dart';

import '../../../../../../../../common/widgets/texts/horizontal_icon_text.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/constants/icons_strings.dart';

class RenewPersonalDataSection extends StatelessWidget {
  const RenewPersonalDataSection({super.key});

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
      TLocalStorage().readData("CUSTOMER_NAME") ?? "",
      TLocalStorage().readData("NATIONALITY") ?? "",
      TLocalStorage().readData("DOB") ?? "",
      TLocalStorage().readData("NATIONAL_ID_NUMBER") ?? "",
      "${TLocalStorage().readData("SELECTED_DOCUMENT_TYPE")} | ${TLocalStorage().readData("DOC_NUMBER")} | ${TLocalStorage().readData("PLACE_OF_ISSUE")} | ${TLocalStorage().readData("RELEASE_DATE")} | ${TLocalStorage().readData("EXPIRATION_DATE")}",
      "${TLocalStorage().readData("CITY")} | ${TLocalStorage().readData("STATE")} | ${TLocalStorage().readData("AREA")} | ${TLocalStorage().readData("STREET")} | ${TLocalStorage().readData("BUILDING_NUMBER")}",
      TLocalStorage().readData("KYC_PERSONAL_DATA_PHONE") ?? "",
      TLocalStorage().readData("KYC_PERSONAL_DATA_EMAIL") ?? "",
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
