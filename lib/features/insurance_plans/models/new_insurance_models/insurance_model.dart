class InsuranceModel {
  String? insuranceType;
  String? purposeOfUse;
  String? goodsType;
  bool? isForHire;
  bool? isDangerousGoods;
  int? passengerCount;
  int? driverCount;
  bool? hasDriverOrOwnerDisability;
  String? previousInsuranceCompany;
  String? previousInsuranceDate;

  String? previousInsuranceType;

  bool? wasPolicyCancelled;

  bool? wasPolicyRejected;

  bool? wasPremiumIncreased;

  bool? wasLossShared;

  String? specificDriverNames;

  bool? coverageWar;

  bool? coverageRiots;

  bool? coverageNaturalDisasters;

  String? accidentHistory;

  bool? additionalDriverCoverage;

  bool? passengerCoverage;

  int? passengerCoveredCount;

  bool? radioCoverage;

  String? insuranceStartDate;

  String? insuranceEndDate;

  bool? transportsGoodsOrPassengersForHire;

  int? garageVehicleCount;

  String? disabilityOrIllness;

  bool? hasCriminalRecord;

  bool? wasVehiclePreviouslyInsured;

  bool? wantsSpecificDriversDiscount;

  InsuranceModel({
    this.insuranceType,
    this.purposeOfUse,
    this.goodsType,
    this.isForHire,
    this.isDangerousGoods,
    this.passengerCount,
    this.driverCount,
    this.hasDriverOrOwnerDisability,
    this.previousInsuranceCompany,
    this.previousInsuranceDate,
    this.previousInsuranceType,
    this.wasPolicyCancelled,
    this.wasPolicyRejected,
    this.wasPremiumIncreased,
    this.wasLossShared,
    this.specificDriverNames,
    this.coverageWar,
    this.coverageRiots,
    this.coverageNaturalDisasters,
    this.accidentHistory,
    this.additionalDriverCoverage,
    this.passengerCoverage,
    this.passengerCoveredCount,
    this.radioCoverage,
    this.insuranceStartDate,
    this.insuranceEndDate,
    this.transportsGoodsOrPassengersForHire,
    this.garageVehicleCount,
    this.disabilityOrIllness,
    this.hasCriminalRecord,
    this.wasVehiclePreviouslyInsured,
    this.wantsSpecificDriversDiscount,
  });

  static InsuranceModel empty() => InsuranceModel(
    insuranceType: '',
    purposeOfUse: '',
    goodsType: '',
    isForHire: false,
    isDangerousGoods: false,
    passengerCount: 0,
    driverCount: 0,
    hasDriverOrOwnerDisability: false,
    previousInsuranceCompany: '',
    previousInsuranceDate: "",
    previousInsuranceType: '',
    wasPolicyCancelled: false,
    wasPolicyRejected: false,
    wasPremiumIncreased: false,
    wasLossShared: false,
    specificDriverNames: '',
    coverageWar: false,
    coverageRiots: false,
    coverageNaturalDisasters: false,
    accidentHistory: '',
    additionalDriverCoverage: false,
    passengerCoverage: false,
    passengerCoveredCount: 0,
    radioCoverage: false,
    insuranceStartDate: "",
    insuranceEndDate: "",
    transportsGoodsOrPassengersForHire: false,
    garageVehicleCount: 0,
    disabilityOrIllness: '',
    hasCriminalRecord: false,
    wasVehiclePreviouslyInsured: false,
    wantsSpecificDriversDiscount: false,

  );

  factory InsuranceModel.fromJson(Map<String, dynamic> json) => InsuranceModel(
    insuranceType: json['insuranceType'],
    purposeOfUse: json['purposeOfUse'],
    goodsType: json['goodsType'],
    isForHire: json['isForHire'],
    isDangerousGoods: json['isDangerousGoods'],
    passengerCount: int.parse(json['passengerCount'].toString()),
    driverCount: int.parse(json['driverCount'].toString()),
    hasDriverOrOwnerDisability: json['hasDriverOrOwnerDisability'],
    previousInsuranceCompany: json['previousInsuranceCompany'],
    previousInsuranceDate: json['previousInsuranceDate'] ,
    previousInsuranceType: json['previousInsuranceType'],
    wasPolicyCancelled: json['wasPolicyCancelled'],
    wasPolicyRejected: json['wasPolicyRejected'],
    wasPremiumIncreased: json['wasPremiumIncreased'],
    wasLossShared: json['wasLossShared'],
    specificDriverNames: json['specificDriverNames'],
    coverageWar: json['coverageWar'],
    coverageRiots: json['coverageRiots'],
    coverageNaturalDisasters: json['coverageNaturalDisasters'],
    accidentHistory: json['accidentHistory'],
    additionalDriverCoverage: json['additionalDriverCoverage'],
    passengerCoverage: json['passengerCoverage'],
    passengerCoveredCount: int.parse(json['passengerCoveredCount'].toString()),
    radioCoverage: json['radioCoverage'],
    insuranceStartDate: json['insuranceStartDate'] ,
    insuranceEndDate: json['insuranceEndDate'],
    transportsGoodsOrPassengersForHire:
    json['transportsGoodsOrPassengersForHire'],
    garageVehicleCount: int.parse(json['garageVehicleCount'].toString()),
    disabilityOrIllness: json['disabilityOrIllness'],
    hasCriminalRecord: json['hasCriminalRecord'],
    wasVehiclePreviouslyInsured: json['wasVehiclePreviouslyInsured'],
    wantsSpecificDriversDiscount: json['wantsSpecificDriversDiscount'],
  );

  Map<String, dynamic> toJson() => {
    "insuranceType": insuranceType,
    "purposeOfUse": purposeOfUse,
    "goodsType": goodsType,
    "isForHire": isForHire,
    "isDangerousGoods": isDangerousGoods,
    "passengerCount": passengerCount,
    "driverCount": driverCount,
    "hasDriverOrOwnerDisability": hasDriverOrOwnerDisability,
    "previousInsuranceCompany": previousInsuranceCompany,
    "previousInsuranceDate": previousInsuranceDate,
    "previousInsuranceType": previousInsuranceType,
    "wasPolicyCancelled": wasPolicyCancelled,
    "wasPolicyRejected": wasPolicyRejected,
    "wasPremiumIncreased": wasPremiumIncreased,
    "wasLossShared": wasLossShared,
    "specificDriverNames": specificDriverNames,
    "coverageWar": coverageWar,
    "coverageRiots": coverageRiots,
    "coverageNaturalDisasters": coverageNaturalDisasters,
    "accidentHistory": accidentHistory,
    "additionalDriverCoverage": additionalDriverCoverage,
    "passengerCoverage": passengerCoverage,
    "passengerCoveredCount": passengerCoveredCount,
    "radioCoverage": radioCoverage,
    "insuranceStartDate": insuranceStartDate,
    "insuranceEndDate": insuranceEndDate,
    "transportsGoodsOrPassengersForHire": transportsGoodsOrPassengersForHire,
    "garageVehicleCount": garageVehicleCount,
    "disabilityOrIllness": disabilityOrIllness,
    "hasCriminalRecord": hasCriminalRecord,
    "wasVehiclePreviouslyInsured": wasVehiclePreviouslyInsured,
    "wantsSpecificDriversDiscount": wantsSpecificDriversDiscount,
  };
}
