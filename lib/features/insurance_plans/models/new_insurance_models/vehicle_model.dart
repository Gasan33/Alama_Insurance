class VehicleModel {
  String? brand;
  String? model;
  String? manufacturingYear;
  int? seatCount;
  int? passengerCapacity;
  int? truckLoadTon;
  double? estimatedValue;
  double? requestedInsuranceAmount;
  String? trafficNumber;
  String? engineNumber;
  String? chassisNumber;
  bool? isOwned;
  bool? isRegistered;
  String? garageAddress;
  String? color;
  String? vehiclePossessionCertificate;
  bool? isInGoodCondition;

  VehicleModel({
    this.brand,
    this.model,
    this.manufacturingYear,
    this.seatCount,
    this.passengerCapacity,
    this.truckLoadTon,
    this.estimatedValue,
    this.requestedInsuranceAmount,
    this.trafficNumber,
    this.engineNumber,
    this.chassisNumber,
    this.isOwned,
    this.isRegistered,
    this.garageAddress,
    this.color,
    this.vehiclePossessionCertificate,
    this.isInGoodCondition,
  });
  static VehicleModel empty() => VehicleModel(
    brand: "",
    model: "",
    manufacturingYear: "",
    seatCount: 0,
    passengerCapacity: 0,
    truckLoadTon: 0,
    estimatedValue: 0.0,
    requestedInsuranceAmount: 0.0,
    trafficNumber: "",
    engineNumber: "",
    chassisNumber: "",
    isOwned: false,
    isRegistered: false,
    garageAddress: "",
    color: "",
    vehiclePossessionCertificate: "",
    isInGoodCondition: false,

  );
  factory VehicleModel.fromJson(Map<String, dynamic> json) => VehicleModel(
    brand: json['brand'],
    model: json['model'],
    manufacturingYear: json['manufacturingYear'],
    seatCount: int.parse(json['seatCount'].toString()),
    passengerCapacity: int.parse(json['passengerCapacity'].toString()),
    truckLoadTon: int.parse(json['truckLoadTon'].toString()),
    estimatedValue: double.parse(json['estimatedValue'].toString()),
    requestedInsuranceAmount: double.parse(json['requestedInsuranceAmount'].toString()),
    trafficNumber: json['trafficNumber'],
    engineNumber: json['engineNumber'],
    chassisNumber: json['chassisNumber'],
    isOwned: json['isOwned'],
    isRegistered: json['isRegistered'],
    garageAddress: json['garageAddress'],
    color: json['color'],
    vehiclePossessionCertificate: json['vehiclePossessionCertificate'],
    isInGoodCondition: json['isInGoodCondition'],
  );

  Map<String, dynamic> toJson() => {
    "brand": brand,
    "model": model,
    "manufacturingYear": manufacturingYear,
    "seatCount": seatCount,
    "passengerCapacity": passengerCapacity,
    "truckLoadTon": truckLoadTon,
    "estimatedValue": estimatedValue,
    "requestedInsuranceAmount": requestedInsuranceAmount,
    "trafficNumber": trafficNumber,
    "engineNumber": engineNumber,
    "chassisNumber": chassisNumber,
    "isOwned": isOwned,
    "isRegistered": isRegistered,
    "garageAddress": garageAddress,
    "color": color,
    "vehiclePossessionCertificate": vehiclePossessionCertificate,
    "isInGoodCondition": isInGoodCondition,
  };
}
