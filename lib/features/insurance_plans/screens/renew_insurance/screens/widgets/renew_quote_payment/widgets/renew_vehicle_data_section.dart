import '../../../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../../../common/widgets/texts/vertical_title_sub_title_widget.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../../../utils/local_storage/storage_utility.dart';

class RenewVehicleDataSection extends StatelessWidget {
  const RenewVehicleDataSection({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      TTexts.brand.tr,
      TTexts.type.tr,
      TTexts.vehicleColor.tr,
      TTexts.manufactureYear.tr,
      TTexts.seatCount.tr,
      TTexts.passengerCount.tr,
      TTexts.tonnage.tr,
      TTexts.currentPrice.tr,
      TTexts.insuranceAmount.tr,
      TTexts.trafficNumber.tr,
      TTexts.engineNumber.tr,
      TTexts.chassisNumber.tr,
    ];
    List<String> subTiles = [
      TLocalStorage().readData("VEHICLE_SELECTED_BRAND") ?? "",
      TLocalStorage().readData("VEHICLE_SELECTED_TYPE") ?? "",
      TLocalStorage().readData("VEHICLE_COLOR") ?? "",
      TLocalStorage().readData("MANUFACTURE_YEAR") ?? "",
      TLocalStorage().readData("VEHICLE_SEAT_COUNT") ??
          "",
      TLocalStorage().readData("VEHICLE_PASSENGER_COUNT") ?? "",
      TLocalStorage().readData("VEHICLE_TONNAGE") ?? "",
      TLocalStorage().readData("VEHICLE_CURRENT_PRICE") ?? "",
      TLocalStorage().readData("VEHICLE_INSURANCE_AMOUNT") ?? "",
      TLocalStorage().readData("VEHICLE_TRAFFIC_NUMBER") ?? "",
      TLocalStorage().readData("VEHICLE_ENGINE_NUMBER") ?? "",
      TLocalStorage().readData("VEHICLE_CHASSIS_NUMBER") ?? "",
    ];


    return TRoundedContainer(
      showBorder: false,
      radius: TSizes.md,
      padding: EdgeInsetsDirectional.all(TSizes.md),
      child: ListLayout(
        itemCount: titles.length,
        separatorHeight: TSizes.md,
        itemBuilder: (_, index) => VerticalTitleSubTitleWidget(
          subTitle: subTiles[index],
          title: titles[index],
          maxLine: 3,
          titleStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600,color: TColors.primary),
          subTitleStyle: Theme.of(context).textTheme.bodySmall,
          crossAxisAlignment: CrossAxisAlignment.start,
          titleAlign: TextAlign.start,
          subTitleAlign: TextAlign.start,
        ),

      ),
    );
  }
}
