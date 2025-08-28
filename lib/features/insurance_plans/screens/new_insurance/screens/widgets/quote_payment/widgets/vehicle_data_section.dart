import '../../../../../../../../common/widgets/layouts/list_layout.dart';
import '../../../../../../../../common/widgets/texts/vertical_title_sub_title_widget.dart';
import '../../../../../../../../data/services/exporter.dart';
import '../../../../../../models/new_insurance_models/vehicle_model.dart';

class VehicleDataSection extends StatelessWidget {
  const VehicleDataSection({super.key, required this.vehicleModel});
final VehicleModel vehicleModel;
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
      vehicleModel.brand  ?? "",
      vehicleModel.model ?? "",
      vehicleModel.color ?? "",
      vehicleModel.manufacturingYear ?? "",
      vehicleModel.seatCount.toString(),
      vehicleModel.passengerCapacity.toString(),
      vehicleModel.truckLoadTon.toString(),
      vehicleModel.requestedInsuranceAmount.toString(),
      vehicleModel.estimatedValue.toString(),
      vehicleModel.trafficNumber  ?? "",
      vehicleModel.engineNumber  ?? "",
      vehicleModel.chassisNumber  ?? "",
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
